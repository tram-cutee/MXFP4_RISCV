// MXFP4: khoi tinh toan MX, do tre co dinh 5 tang (kien truc B), thay cho ban 2 tang cua Phase 3-4.
//
//   E  (tang EX) : to hop tu rs1, rs2, acc, funct7 -> thanh ghi s1_*  (tich 8 cap E2M1, giai ma acc, tach FP32 cho cvt.mx)
//   M  (tang MEM): doc scale (scale_a, scale_b), tinh |T| chuan hoa, so mu, ket qua som cua cac lenh khac dot -> s2_*
//   X1           : chon toan hang lon hon, can thang hang (dich phai + sticky)                              -> s3_*
//   X2           : cong/tru, tri tuyet doi, vi tri bit cao nhat, so mu chua lam tron                         -> s4_*
//   X3           : chuan hoa, lam tron RNE, dong goi; `result` to hop o cuoi X3, duoc thanh ghi ngoai khoi (kenh ghi MX o W)
//
// Moi lenh di qua dung 5 tang (E, M, X1, X2, X3), khong stall, khong cho: lenh sau vao E o chu ky ke tiep.
// Ghi scale (mx.sscale, mx.sset) van o tang M nhu cu (scale_we/scale_widx/scale_wdata, ghi o W cua pipeline chinh).
// Semantics so hoc khong doi so voi ban 2 tang: cung cac ham, cung thu tu phep tinh, chi chen thanh ghi giua cac tang.
//
// Lenh (funct3):  000 mx.dot   001 mx.cvt.mx   010 mx.cvt.f32   011 mx.amax
//                 100 mx.sscale 101 mx.sget    110 mx.sset      111 mx.fadd (MXFP4: rd = RNE_FP32(rd + rs1), dung chung X1-X3; tong chinh xac = 0 -> +0)
// funct7:         dot: [2:0]=Sa [5:3]=Sb | cvt.mx: [1:0]=p [4:2]=s | cvt.f32: [2:0]=e [5:3]=s | khac: [2:0]=s
//
// Khoi nay KHONG kiem tra bit du tru va khong giai ma illegal (viec cua Control_Unit). valid = 0 thi
// lenh la bong (bubble): khong co tac dung phu (scale_we = 0, result = 0 o cuoi X3).
module mxfp4_unit (
    input         clk, rst_n,
    // ---- tang E
    input         valid,
    input  [2:0]  funct3,
    input  [6:0]  funct7,
    input  [31:0] rs1, rs2, acc,
    // ---- tang M
    input  [7:0]  scale_a, scale_b,          // gia tri scale do ben ngoai doc theo scale_ridx_a/b
    output [2:0]  scale_ridx_a, scale_ridx_b,
    output        scale_we,                  // ghi scale file (mx.sscale, mx.sset), ghi o tang W cua pipeline chinh
    output [2:0]  scale_widx,
    output [7:0]  scale_wdata,
    // ---- tang X3
    output reg [31:0] result                 // ket qua GPR, to hop, hop le trong chu ky X3 cua lenh
);

    localparam [2:0] OP_DOT = 3'b000, OP_CVT_MX = 3'b001, OP_CVT_F32 = 3'b010, OP_AMAX = 3'b011,
                     OP_SSCALE = 3'b100, OP_SGET = 3'b101, OP_SSET = 3'b110;
    localparam [2:0] OP_FADD = 3'b111;                         // MXFP4: mx.fadd
    localparam [31:0] NAN_CANON = 32'h7FC00000;

    // ======================================================================== ham phu
    // |gia tri E2M1| theo don vi 0.5: 0, .5, 1, 1.5, 2, 3, 4, 6 -> 0, 1, 2, 3, 4, 6, 8, 12
    function [3:0] half_units;
        input [2:0] c;
        case (c)
            3'd0: half_units = 4'd0;   3'd1: half_units = 4'd1;
            3'd2: half_units = 4'd2;   3'd3: half_units = 4'd3;
            3'd4: half_units = 4'd4;   3'd5: half_units = 4'd6;
            3'd6: half_units = 4'd8;   default: half_units = 4'd12;
        endcase
    endfunction

    // vi tri bit 1 cao nhat (v != 0)
    function [4:0] msb_index;
        input [27:0] v;
        integer k;
        begin
            msb_index = 5'd0;
            for (k = 0; k < 28; k = k + 1)
                if (v[k]) msb_index = k;
        end
    endfunction

    // Tach FP32 cho mx.cvt.mx: x = man * 2^ee, ebase = ee + 129 (ee = e-150 voi normal, -149 voi subnormal)
    // tra ve {nan, inf, zero, sign, man[23:0], ebase[9:0]}
    function [37:0] split_f32;
        input [31:0] x;
        reg nan, inf, zero;
        reg [23:0] man;
        reg [9:0] ebase;
        begin
            nan  = (x[30:23] == 8'hFF) && (x[22:0] != 23'b0);
            inf  = (x[30:23] == 8'hFF) && (x[22:0] == 23'b0);
            zero = (x[30:23] == 8'h00) && (x[22:0] == 23'b0);
            if (x[30:23] == 8'h00) begin
                man = {1'b0, x[22:0]};
                ebase = -10'sd20;
            end else begin
                man = {1'b1, x[22:0]};
                ebase = {2'b0, x[30:23]} - 10'd21;
            end
            split_f32 = {nan, inf, zero, x[31], man, ebase};
        end
    endfunction

    // FP32 (da tach) -> nibble E2M1 voi scale s. u = 4*|x|*2^(127-s) = man * 2^j, j = ebase - s.
    // RNE tren luoi {0,2,4,6,8,12,16,24} (don vi 0.25), hoa chon chan, saturate. Dung q = floor(u) (cat o 63)
    // va sticky (phan le != 0) de so sanh voi cac nguong 1, 3, 5, 7, 10, 14, 20.
    function [3:0] cvt_elem;
        input [37:0] f;
        input [7:0] s;
        reg nan, inf, zero, sign;
        reg [23:0] m;
        reg signed [9:0] eb;
        reg signed [11:0] j;
        reg [11:0] sh;
        reg [27:0] qf;
        reg [5:0] q;
        reg st;
        reg gt1, ge3, gt5, ge7, gt10, ge14, gt20;
        reg [2:0] code;
        begin
            {nan, inf, zero, sign, m, eb} = f;
            j = eb - $signed({4'b0, s});
            st = 1'b0;
            if (j >= 12'sd5) begin                      // u >= 32: bao hoa
                q = 6'd63;
            end else if (j >= 12'sd0) begin
                qf = {4'b0, m} << j[2:0];
                q = (qf > 28'd63) ? 6'd63 : qf[5:0];
            end else begin
                sh = -j;
                if (sh >= 12'd25) begin                 // u < 0.5: ve 0, con sticky
                    q = 6'd0;
                    st = 1'b1;
                end else begin
                    qf = {4'b0, m} >> sh[4:0];
                    q = (qf > 28'd63) ? 6'd63 : qf[5:0];
                    st = |(m & ((24'd1 << sh[4:0]) - 24'd1));
                end
            end
            gt1  = (q > 6'd1)  | ((q == 6'd1)  & st);
            ge3  = (q >= 6'd3);
            gt5  = (q > 6'd5)  | ((q == 6'd5)  & st);
            ge7  = (q >= 6'd7);
            gt10 = (q > 6'd10) | ((q == 6'd10) & st);
            ge14 = (q >= 6'd14);
            gt20 = (q > 6'd20) | ((q == 6'd20) & st);
            code = gt1 + ge3 + gt5 + ge7 + gt10 + ge14 + gt20;
            if (s == 8'hFF || nan) cvt_elem = 4'b0000;           // block NaN hoac phan tu NaN
            else if (inf)          cvt_elem = {sign, 3'b111};     // Inf: saturate
            else if (zero)         cvt_elem = {sign, 3'b000};
            else                   cvt_elem = {sign, code};
        end
    endfunction

    // nibble E2M1 -> FP32 chinh xac: +-(c) * 2^(s-127), subnormal / tran xu ly day du
    function [31:0] cvt_f32_bits;
        input [3:0] nib;
        input [7:0] s;
        reg sign, half;
        reg signed [11:0] el, expf;
        begin
            sign = nib[3];
            case (nib[2:0])
                3'd1: begin el = -12'sd1; half = 1'b0; end      // 0.5 = 1.0 * 2^-1
                3'd2: begin el = 12'sd0;  half = 1'b0; end      // 1.0
                3'd3: begin el = 12'sd0;  half = 1'b1; end      // 1.5
                3'd4: begin el = 12'sd1;  half = 1'b0; end      // 2.0
                3'd5: begin el = 12'sd1;  half = 1'b1; end      // 3.0
                3'd6: begin el = 12'sd2;  half = 1'b0; end      // 4.0
                default: begin el = 12'sd2; half = 1'b1; end    // 6.0
            endcase
            expf = el + $signed({4'b0, s});                     // truong exponent co bias (bias 127 triet tieu)
            if (s == 8'hFF)            cvt_f32_bits = NAN_CANON;
            else if (nib[2:0] == 3'd0) cvt_f32_bits = {sign, 31'b0};
            else if (expf >= 12'sd255) cvt_f32_bits = {sign, 8'hFF, 23'b0};
            else if (expf >= 12'sd1)   cvt_f32_bits = {sign, expf[7:0], half, 22'b0};
            else if (expf == 12'sd0)   cvt_f32_bits = {sign, 8'h00, 1'b1, half, 21'b0};      // subnormal
            else                       cvt_f32_bits = {sign, 8'h00, 1'b0, 1'b1, half, 20'b0}; // expf = -1
        end
    endfunction

    // ======================================================================== tang E
    // ---- giai ma truong chi so / vi tri theo lenh
    reg [2:0] n_idx_a, n_idx_b, n_e;
    reg [1:0] n_p;
    always @(*) begin
        n_idx_a = funct7[2:0];
        n_idx_b = funct7[5:3];
        n_p = funct7[1:0];
        n_e = funct7[2:0];
        case (funct3)
            OP_DOT:     begin n_idx_a = funct7[2:0]; n_idx_b = funct7[5:3]; end
            OP_CVT_MX:  begin n_idx_a = funct7[4:2]; n_p = funct7[1:0]; end
            OP_CVT_F32: begin n_idx_a = funct7[5:3]; n_e = funct7[2:0]; end
            default:    n_idx_a = funct7[2:0];
        endcase
    end

    // ---- mx.dot: T = sum A[i]*B[i] (don vi 0.25). Tang E cong 4 tich dau (t_lo) va 4 tich sau (t_hi), moi tong signed 11 bit;
    //      tang M cong hai tong lai, lay |T| va chuan hoa.
    integer i;
    reg [7:0] prod;
    reg signed [10:0] t_lo, t_hi;
    always @(*) begin
        t_lo = 11'sd0;
        t_hi = 11'sd0;
        for (i = 0; i < 8; i = i + 1) begin
            prod = half_units(rs1[4*i +: 3]) * half_units(rs2[4*i +: 3]);   // toi da 12*12 = 144
            if (i < 4) begin
                if (rs1[4*i+3] ^ rs2[4*i+3]) t_lo = t_lo - $signed({3'b0, prod});
                else                         t_lo = t_lo + $signed({3'b0, prod});
            end else begin
                if (rs1[4*i+3] ^ rs2[4*i+3]) t_hi = t_hi - $signed({3'b0, prod});
                else                         t_hi = t_hi + $signed({3'b0, prod});
            end
        end
    end

    // ---- giai ma acc: chuan hoa mantissa (ke ca subnormal)
    wire        n_a_nan  = (acc[30:23] == 8'hFF) && (acc[22:0] != 23'b0);
    wire        n_a_inf  = (acc[30:23] == 8'hFF) && (acc[22:0] == 23'b0);
    wire        n_a_zero = (acc[30:23] == 8'h00) && (acc[22:0] == 23'b0);
    wire [4:0]  a_top    = msb_index({5'b0, acc[22:0]});        // bit cao nhat cua phan le (subnormal)
    wire [23:0] n_a_man  = (acc[30:23] == 8'h00) ? ({1'b0, acc[22:0]} << (5'd23 - a_top)) : {1'b1, acc[22:0]};
    wire signed [9:0] n_a_ea = (acc[30:23] == 8'h00) ? ($signed({5'b0, a_top}) - 10'sd149)
                                                      : ($signed({2'b0, acc[30:23]}) - 10'sd127);

    // ---- mx.fadd (MXFP4): toan hang thu hai y = rs1, giai ma giong acc (mantissa chuan hoa, ke ca subnormal)
    wire        n_y_nan  = (rs1[30:23] == 8'hFF) && (rs1[22:0] != 23'b0);
    wire        n_y_inf  = (rs1[30:23] == 8'hFF) && (rs1[22:0] == 23'b0);
    wire        n_y_zero = (rs1[30:23] == 8'h00) && (rs1[22:0] == 23'b0);
    wire [4:0]  y_top    = msb_index({5'b0, rs1[22:0]});
    wire [23:0] n_y_man  = (rs1[30:23] == 8'h00) ? ({1'b0, rs1[22:0]} << (5'd23 - y_top)) : {1'b1, rs1[22:0]};
    wire signed [9:0] n_y_ea = (rs1[30:23] == 8'h00) ? ($signed({5'b0, y_top}) - 10'sd149)
                                                      : ($signed({2'b0, rs1[30:23]}) - 10'sd127);
    reg        s1_y_nan, s1_y_inf, s1_y_zero, s1_y_sign;
    reg [23:0] s1_y_man;
    reg signed [9:0] s1_y_ea;
    reg [31:0] s1_y_bits;
    always @(posedge clk) begin                                 // du lieu, khong can reset (s1_valid va s1_op quyet dinh co dung hay khong)
        s1_y_nan <= n_y_nan;  s1_y_inf <= n_y_inf;  s1_y_zero <= n_y_zero;  s1_y_sign <= rs1[31];
        s1_y_man <= n_y_man;  s1_y_ea <= n_y_ea;    s1_y_bits <= rs1;
    end

    // ---- mx.cvt.mx
    wire [37:0] n_x0 = split_f32(rs1);
    wire [37:0] n_x1 = split_f32(rs2);

    // ---- mx.cvt.f32: chon phan tu e cua rs1
    wire [3:0] n_nib = rs1[4*n_e +: 4];

    // ---- mx.amax, mx.sscale, mx.sset: tinh het o tang E
    wire [7:0] ex1 = rs1[30:23];
    wire [7:0] ex2 = rs2[30:23];
    wire [7:0] amax_01 = (acc[7:0] > ex1) ? acc[7:0] : ex1;
    wire [7:0] amax_v  = (amax_01 > ex2) ? amax_01 : ex2;
    wire [7:0] sscale_v = (rs1[7:0] == 8'hFF) ? 8'hFF : ((rs1[7:0] <= 8'd2) ? 8'd0 : (rs1[7:0] - 8'd2));
    reg [31:0] n_pre;
    always @(*) begin
        case (funct3)
            OP_AMAX:   n_pre = {24'b0, amax_v};
            OP_SSCALE: n_pre = {24'b0, sscale_v};
            default:   n_pre = {24'b0, rs1[7:0]};               // mx.sset: ghi tho
        endcase
    end

    // ---- thanh ghi E -> M
    reg        s1_valid;
    reg [2:0]  s1_op, s1_idx_a, s1_idx_b, s1_e;
    reg [1:0]  s1_p;
    reg [31:0] s1_acc, s1_pre;
    reg signed [10:0] s1_t_lo, s1_t_hi;
    reg        s1_a_nan, s1_a_inf, s1_a_zero, s1_a_sign;
    reg [23:0] s1_a_man;
    reg signed [9:0] s1_a_ea;
    reg [37:0] s1_x0, s1_x1;
    reg [3:0]  s1_nib;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s1_valid <= 1'b0;  s1_op <= 3'b0;   s1_idx_a <= 3'b0; s1_idx_b <= 3'b0; s1_e <= 3'b0; s1_p <= 2'b0;
            s1_acc <= 32'b0;   s1_pre <= 32'b0; s1_t_lo <= 11'sd0; s1_t_hi <= 11'sd0;
            s1_a_nan <= 1'b0;  s1_a_inf <= 1'b0;  s1_a_zero <= 1'b0; s1_a_man <= 24'b0; s1_a_ea <= 10'sd0; s1_a_sign <= 1'b0;
            s1_x0 <= 38'b0;    s1_x1 <= 38'b0;    s1_nib <= 4'b0;
        end else begin
            s1_valid <= valid;
            s1_op <= funct3;   s1_idx_a <= n_idx_a; s1_idx_b <= n_idx_b; s1_e <= n_e; s1_p <= n_p;
            s1_acc <= acc;     s1_pre <= n_pre;     s1_t_lo <= t_lo;  s1_t_hi <= t_hi;
            s1_a_nan <= n_a_nan;   s1_a_inf <= n_a_inf;   s1_a_zero <= n_a_zero;
            s1_a_man <= n_a_man;   s1_a_ea <= n_a_ea;     s1_a_sign <= acc[31];
            s1_x0 <= n_x0;         s1_x1 <= n_x1;          s1_nib <= n_nib;
        end
    end

    // ======================================================================== tang M
    assign scale_ridx_a = s1_idx_a;
    assign scale_ridx_b = s1_idx_b;
    assign scale_widx   = s1_idx_a;
    assign scale_wdata  = s1_pre[7:0];
    assign scale_we     = s1_valid && (s1_op == OP_SSCALE || s1_op == OP_SSET);

    // ---- mx.dot: |T|, chuan hoa T (bit 23 = 1), so mu cua T*2^(Sa+Sb-256)
    wire signed [11:0] m_t_sum = s1_t_lo + s1_t_hi;             // T, |T| <= 1152
    wire        m_t_neg  = m_t_sum[11];
    wire [11:0] m_t_abs  = m_t_neg ? -m_t_sum : m_t_sum;
    wire [10:0] m_t_mag  = m_t_abs[10:0];                       // |T| <= 1152 < 2048
    wire        m_t_zero = (m_t_sum == 12'sd0);
    wire [3:0]  m_t_tl   = msb_index({17'b0, m_t_mag});
    wire [23:0] m_t_man  = {13'b0, m_t_mag} << (5'd23 - m_t_tl);
    wire signed [11:0] m_eb = $signed({4'b0, scale_a}) + $signed({4'b0, scale_b}) - 12'sd256 + $signed({8'b0, m_t_tl});

    // ---- mx.dot: truong hop dac biet (NaN, Inf, T = 0) co ket qua ngay
    reg        m_sp_en;
    reg [31:0] m_sp_res;
    always @(*) begin
        m_sp_en  = 1'b1;
        m_sp_res = 32'b0;
        if (scale_a == 8'hFF || scale_b == 8'hFF || s1_a_nan) m_sp_res = NAN_CANON;
        else if (s1_a_inf)                                    m_sp_res = s1_acc;
        else if (m_t_zero)                                    m_sp_res = s1_a_zero ? 32'b0 : s1_acc;   // tich = 0: +0 neu acc la +-0, nguoc lai giu acc
        else                                                  m_sp_en  = 1'b0;
    end

    // ---- mx.cvt.mx: nibble 2p <- rs1, nibble 2p+1 <- rs2, giu nguyen cac nibble khac cua rd (acc)
    wire [3:0]  nib0 = cvt_elem(s1_x0, scale_a);
    wire [3:0]  nib1 = cvt_elem(s1_x1, scale_a);
    wire [31:0] cvt_mx_mask = 32'hFF << {s1_p, 3'b000};
    wire [31:0] cvt_mx_res  = (s1_acc & ~cvt_mx_mask) | ({24'b0, nib1, nib0} << {s1_p, 3'b000});

    // ---- mx.fadd: truong hop dac biet (NaN, Inf, y = 0) co ket qua ngay; con lai y di vao phia "T" cua X1
    wire m_f_nan = s1_a_nan || s1_y_nan || (s1_a_inf && s1_y_inf && (s1_acc[31] != s1_y_sign));
    reg        m_f_sp_en;
    reg [31:0] m_f_sp_res;
    always @(*) begin
        m_f_sp_en  = 1'b1;
        m_f_sp_res = 32'b0;
        if (m_f_nan)          m_f_sp_res = NAN_CANON;
        else if (s1_a_inf)    m_f_sp_res = s1_acc;
        else if (s1_y_inf)    m_f_sp_res = s1_y_bits;
        else if (s1_y_zero)   m_f_sp_res = s1_a_zero ? 32'b0 : s1_acc;       // y = 0: giu acc; acc = 0 va y = 0 -> +0
        else                  m_f_sp_en  = 1'b0;
    end
    wire        m_ft_neg = (s1_op == OP_FADD) ? s1_y_sign : m_t_neg;                        // toan hang "T" cua X1: y (mx.fadd) hoac tong tich (mx.dot)
    wire [23:0] m_ft_man = (s1_op == OP_FADD) ? s1_y_man  : m_t_man;
    wire signed [11:0] m_ft_eb = (s1_op == OP_FADD) ? {{2{s1_y_ea[9]}}, s1_y_ea} : m_eb;

    // ---- ket qua som: moi lenh khac dot, va dot o truong hop dac biet
    reg        m_early;
    reg [31:0] m_res;
    always @(*) begin
        m_early = 1'b1;
        m_res   = 32'b0;
        case (s1_op)
            OP_DOT:     begin m_early = m_sp_en; m_res = m_sp_res; end
            OP_FADD:    begin m_early = m_f_sp_en; m_res = m_f_sp_res; end     // MXFP4: mx.fadd
            OP_CVT_MX:  m_res = cvt_mx_res;
            OP_CVT_F32: m_res = cvt_f32_bits(s1_nib, scale_a);
            OP_AMAX:    m_res = s1_pre;
            OP_SGET:    m_res = {24'b0, scale_a};
            default:    m_res = 32'b0;                          // sscale, sset: khong ghi GPR
        endcase
    end

    // ---- thanh ghi M -> X1
    reg        s2_valid, s2_early;
    reg [31:0] s2_res;
    reg        s2_t_neg, s2_a_sign, s2_a_zero;
    reg [23:0] s2_t_man, s2_a_man;
    reg signed [9:0]  s2_a_ea;
    reg signed [11:0] s2_eb;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s2_valid <= 1'b0;  s2_early <= 1'b0;
        end else begin
            s2_valid <= s1_valid;  s2_early <= m_early;
        end
    end
    always @(posedge clk) begin
        s2_res <= m_res;
        s2_t_neg <= m_ft_neg;  s2_a_sign <= s1_a_sign;  s2_a_zero <= s1_a_zero;     // MXFP4: m_ft_* = m_t_* cho mx.dot, y cho mx.fadd
        s2_t_man <= m_ft_man;  s2_a_man <= s1_a_man;    s2_a_ea <= s1_a_ea;   s2_eb <= m_ft_eb;
    end

    // ======================================================================== tang X1: chon toan hang lon hon, can thang hang
    wire signed [11:0] x1_ea = s2_a_ea;
    reg [23:0] x1_mx, x1_my;
    reg        x1_sx, x1_sy, x1_swap, x1_sub, x1_st;
    reg signed [11:0] x1_ex, x1_diff;
    reg [26:0] x1_xf, x1_yf, x1_ysh, x1_yop;
    always @(*) begin
        x1_swap = s2_a_zero || (s2_eb > x1_ea);
        if (x1_swap) begin
            x1_ex = s2_eb;  x1_mx = s2_t_man;  x1_sx = s2_t_neg;
            x1_my = s2_a_zero ? 24'b0 : s2_a_man;  x1_sy = s2_a_sign;
            x1_diff = s2_a_zero ? 12'sd0 : (s2_eb - x1_ea);
        end else begin
            x1_ex = x1_ea;  x1_mx = s2_a_man;  x1_sx = s2_a_sign;
            x1_my = s2_t_man;  x1_sy = s2_t_neg;
            x1_diff = x1_ea - s2_eb;
        end
        x1_sub = s2_a_zero ? 1'b0 : (x1_sx ^ x1_sy);
        // can Y sang phai, gom phan roi vao bit sticky (bit 0)
        x1_xf = {x1_mx, 3'b000};
        x1_yf = {x1_my, 3'b000};
        if (x1_diff >= 12'sd27) begin
            x1_ysh = 27'b0;
            x1_st = (x1_my != 24'b0);
        end else begin
            x1_ysh = x1_yf >> x1_diff[4:0];
            x1_st = |(x1_yf & ((27'd1 << x1_diff[4:0]) - 27'd1));
        end
        x1_yop = {x1_ysh[26:1], x1_ysh[0] | x1_st};
    end

    // ---- thanh ghi X1 -> X2
    reg        s3_valid, s3_early;
    reg [31:0] s3_res;
    reg signed [11:0] s3_ex;
    reg        s3_sx, s3_sub;
    reg [26:0] s3_xf, s3_yop;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s3_valid <= 1'b0;  s3_early <= 1'b0;
        end else begin
            s3_valid <= s2_valid;  s3_early <= s2_early;
        end
    end
    always @(posedge clk) begin
        s3_res <= s2_res;
        s3_ex <= x1_ex;  s3_sx <= x1_sx;  s3_sub <= x1_sub;  s3_xf <= x1_xf;  s3_yop <= x1_yop;
    end

    // ======================================================================== tang X2: cong/tru, tri tuyet doi, vi tri bit cao nhat
    reg [28:0] x2_s29, x2_s29r;
    reg        x2_neg, x2_sr;
    reg [27:0] x2_mag;
    reg [4:0]  x2_p;
    reg signed [11:0] x2_eunc, x2_ltot;
    always @(*) begin
        x2_s29  = s3_sub ? ({2'b0, s3_xf} - {2'b0, s3_yop}) : ({2'b0, s3_xf} + {2'b0, s3_yop});
        x2_s29r = {2'b0, s3_yop} - {2'b0, s3_xf};                   // -(x - y), tinh song song de khong phai noi tiep bo doi dau
        x2_neg = s3_sub && x2_s29[28];
        x2_mag = x2_neg ? x2_s29r[27:0] : x2_s29[27:0];
        x2_sr  = x2_neg ? ~s3_sx : s3_sx;
        x2_p   = msb_index(x2_mag);
        x2_eunc = s3_ex + $signed({7'b0, x2_p}) - 12'sd26;
        x2_ltot = (x2_eunc >= -12'sd126) ? (12'sd26 - $signed({7'b0, x2_p})) : (s3_ex + 12'sd126);
    end

    // ---- thanh ghi X2 -> X3
    reg        s4_valid, s4_early;
    reg [31:0] s4_res;
    reg [27:0] s4_mag;
    reg        s4_sr;
    reg signed [11:0] s4_eunc, s4_ltot;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s4_valid <= 1'b0;  s4_early <= 1'b0;
        end else begin
            s4_valid <= s3_valid;  s4_early <= s3_early;
        end
    end
    always @(posedge clk) begin
        s4_res <= s3_res;
        s4_mag <= x2_mag;  s4_sr <= x2_sr;  s4_eunc <= x2_eunc;  s4_ltot <= x2_ltot;
    end

    // ======================================================================== tang X3: chuan hoa, lam tron RNE, dong goi
    reg [31:0] dot_res;
    reg signed [11:0] x3_ef, x3_expf, x3_r;
    reg        x3_ru;
    reg [26:0] x3_f;
    reg [55:0] x3_tmp;
    reg [24:0] x3_m25;
    always @(*) begin
        x3_ef = 0; x3_expf = 0; x3_r = 0; x3_ru = 0; x3_f = 0; x3_tmp = 0; x3_m25 = 0;
        dot_res = 32'b0;
        if (s4_mag == 28'b0) begin
            dot_res = 32'b0;                                    // trien tieu chinh xac -> +0
        end else begin
            // chuan hoa (hoac dua ve vung subnormal)
            if (s4_ltot >= 12'sd0) begin
                x3_tmp = {28'b0, s4_mag} << s4_ltot[5:0];
                x3_f = x3_tmp[26:0];
            end else begin
                x3_r = -s4_ltot;
                if (x3_r >= 12'd28) begin
                    x3_f = {26'b0, 1'b1};                       // mag != 0: chi con sticky
                end else begin
                    x3_tmp = {28'b0, s4_mag} >> x3_r[4:0];
                    x3_f = x3_tmp[26:0];
                    x3_f[0] = x3_f[0] | (|(s4_mag & ((28'd1 << x3_r[4:0]) - 28'd1)));
                end
            end
            // lam tron RNE
            x3_ru = x3_f[2] & (x3_f[1] | x3_f[0] | x3_f[3]);
            x3_m25 = {1'b0, x3_f[26:3]} + {24'b0, x3_ru};
            x3_ef = (s4_eunc >= -12'sd126) ? s4_eunc : -12'sd126;
            if (x3_m25[24]) begin
                x3_m25 = x3_m25 >> 1;
                x3_ef = x3_ef + 12'sd1;
            end
            x3_expf = x3_ef + 12'sd127;
            if (!x3_m25[23])             dot_res = {s4_sr, 8'h00, x3_m25[22:0]};            // subnormal hoac ve 0
            else if (x3_expf >= 12'sd255) dot_res = {s4_sr, 8'hFF, 23'b0};                  // tran -> Inf
            else                         dot_res = {s4_sr, x3_expf[7:0], x3_m25[22:0]};
        end
    end

    always @(*) begin
        result = 32'b0;
        if (s4_valid) result = s4_early ? s4_res : dot_res;
    end

endmodule
