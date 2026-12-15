`timescale 1ns/1ps
// Testbench doc lap cho mxfp4_unit: so khop bit-exact voi golden model (mx/vectors/*.hex).
//
// Chay (tu thu muc mx/tb):
//   iverilog -g2012 -o tb.vvp ../rtl/mxfp4_unit.sv tb_mxfp4_unit.sv && vvp -n tb.vvp
//   Questa (chua kiem chung):  vlog -sv ../rtl/mxfp4_unit.sv tb_mxfp4_unit.sv && vsim -c tb_mxfp4_unit -do "run -all; quit"
//   Doi thu muc vector:        +vecdir=/duong/dan/   (mac dinh ../vectors/)
//
// Giao thuc thoi gian (xem tieu de mxfp4_unit.sv): lenh vao tang E o chu ky t. Tang M (chu ky t+1) can scale_a/scale_b
// va cho chi so scale, ghi scale; ket qua GPR to hop o cuoi tang X3 (chu ky t+4). Moi chu ky nap mot lenh (back-to-back).
module tb_mxfp4_unit;

    localparam [2:0] OP_DOT = 3'b000, OP_CVT_MX = 3'b001, OP_CVT_F32 = 3'b010, OP_AMAX = 3'b011,
                     OP_SSCALE = 3'b100, OP_SGET = 3'b101, OP_SSET = 3'b110;
    localparam NMAX = 20000;

    reg clk = 1'b0, rst_n = 1'b0;
    always #10 clk = ~clk;

    // ---- DUT
    reg         valid;
    reg  [2:0]  funct3;
    reg  [6:0]  funct7;
    reg  [31:0] rs1, rs2, acc;
    reg  [7:0]  scale_a, scale_b;
    wire [2:0]  scale_ridx_a, scale_ridx_b, scale_widx;
    wire [31:0] result;
    wire        scale_we;
    wire [7:0]  scale_wdata;

    mxfp4_unit dut (
        .clk(clk), .rst_n(rst_n), .valid(valid), .funct3(funct3), .funct7(funct7),
        .rs1(rs1), .rs2(rs2), .acc(acc),
        .scale_a(scale_a), .scale_b(scale_b),
        .scale_ridx_a(scale_ridx_a), .scale_ridx_b(scale_ridx_b), .result(result),
        .scale_we(scale_we), .scale_widx(scale_widx), .scale_wdata(scale_wdata)
    );

    // ---- bo nho doc tu file hex
    reg [31:0] m_dot  [0:49999];
    reg [31:0] m_cmx  [0:29999];
    reg [31:0] m_cf32 [0:29999];
    reg [31:0] m_amax [0:9999];
    reg [31:0] m_ssc  [0:999];
    string vecdir;

    // ---- danh sach lenh hop nhat
    //   kind 0: so sanh result voi u_exp     kind 1: so sanh scale_we/scale_widx/scale_wdata
    reg [2:0]  u_op   [0:NMAX-1];
    reg [6:0]  u_f7   [0:NMAX-1];
    reg [31:0] u_rs1  [0:NMAX-1];
    reg [31:0] u_rs2  [0:NMAX-1];
    reg [31:0] u_acc  [0:NMAX-1];
    reg [7:0]  u_sa   [0:NMAX-1];
    reg [7:0]  u_sb   [0:NMAX-1];
    reg [31:0] u_exp  [0:NMAX-1];
    reg        u_kind [0:NMAX-1];
    integer    n_items;
    integer    errors;
    integer    checked_result, checked_scale, checked_bubbles, checked_idx;
    reg [31:0] lfsr;

    function [31:0] next_rand(input [31:0] x);      // xorshift32: xac dinh, khong phu thuoc simulator
        begin
            next_rand = x ^ (x << 13);
            next_rand = next_rand ^ (next_rand >> 17);
            next_rand = next_rand ^ (next_rand << 5);
        end
    endfunction

    task add_item(input [2:0] op, input [6:0] f7, input [31:0] a, input [31:0] b, input [31:0] c,
                  input [7:0] sa, input [7:0] sb, input [31:0] e, input kind);
        begin
            u_op[n_items] = op;  u_f7[n_items] = f7;  u_rs1[n_items] = a;  u_rs2[n_items] = b;
            u_acc[n_items] = c;  u_sa[n_items] = sa;  u_sb[n_items] = sb;  u_exp[n_items] = e;
            u_kind[n_items] = kind;
            n_items = n_items + 1;
        end
    endtask

    integer k, n;
    reg [31:0] w0, w1, w2, w3, w4;
    reg [2:0] ia, ib;

    task build_items;
        begin
            n_items = 0;
            // dot: acc, A, B, {16'b0,Sb,Sa}, expected
            n = m_dot[0];
            for (k = 0; k < n; k = k + 1) begin
                ia = k % 8;  ib = (k / 8) % 8;
                add_item(OP_DOT, {1'b0, ib, ia}, m_dot[1+5*k+1], m_dot[1+5*k+2], m_dot[1+5*k+0],
                         m_dot[1+5*k+3][7:0], m_dot[1+5*k+3][15:8], m_dot[1+5*k+4], 1'b0);
            end
            // cvt_mx: rd_old, rs1, rs2, {22'b0,p,S}, expected
            n = m_cmx[0];
            for (k = 0; k < n; k = k + 1) begin
                ia = k % 8;
                add_item(OP_CVT_MX, {2'b00, ia, m_cmx[1+5*k+3][9:8]}, m_cmx[1+5*k+1], m_cmx[1+5*k+2], m_cmx[1+5*k+0],
                         m_cmx[1+5*k+3][7:0], 8'h00, m_cmx[1+5*k+4], 1'b0);
            end
            // cvt_f32: word, {21'b0,e,S}, expected
            n = m_cf32[0];
            for (k = 0; k < n; k = k + 1) begin
                ia = k % 8;
                add_item(OP_CVT_F32, {1'b0, ia, m_cf32[1+3*k+1][10:8]}, m_cf32[1+3*k+0], 32'b0, 32'b0,
                         m_cf32[1+3*k+1][7:0], 8'h00, m_cf32[1+3*k+2], 1'b0);
            end
            // amax: rd, rs1, rs2, expected
            n = m_amax[0];
            for (k = 0; k < n; k = k + 1)
                add_item(OP_AMAX, 7'b0, m_amax[1+4*k+1], m_amax[1+4*k+2], m_amax[1+4*k+0], 8'h00, 8'h00, m_amax[1+4*k+3], 1'b0);
            // sscale: rs1, expected (ghi scale file)
            n = m_ssc[0];
            for (k = 0; k < n; k = k + 1)
                add_item(OP_SSCALE, {4'b0, k[2:0]}, m_ssc[1+2*k+0], 32'b0, 32'b0, 8'h00, 8'h00, m_ssc[1+2*k+1], 1'b1);
            // sget / sset: do tinh nhat nen chi dinh nghia truc tiep trong TB (khong co trong golden)
            lfsr = 32'h1BADB002;
            for (k = 0; k < 256; k = k + 1) begin
                lfsr = next_rand(lfsr);  w0 = lfsr;
                lfsr = next_rand(lfsr);  w1 = lfsr;
                add_item(OP_SGET, {4'b0, k[2:0]}, w0, w1, w1, w0[7:0], w1[7:0], {24'b0, w0[7:0]}, 1'b0);
                add_item(OP_SSET, {4'b0, k[2:0]}, w0, w1, w1, 8'h00, 8'h00, {24'b0, w0[7:0]}, 1'b1);
            end
        end
    endtask

    // ---- kiem tra tang M cua mot lenh: chi so scale, ghi scale
    task check_m(input integer idx);
        reg [2:0] exp_ra, exp_rb;
        begin
            case (u_op[idx])
                OP_DOT:     begin exp_ra = u_f7[idx][2:0]; exp_rb = u_f7[idx][5:3]; end
                OP_CVT_MX:  begin exp_ra = u_f7[idx][4:2]; exp_rb = scale_ridx_b; end
                OP_CVT_F32: begin exp_ra = u_f7[idx][5:3]; exp_rb = scale_ridx_b; end
                default:    begin exp_ra = u_f7[idx][2:0]; exp_rb = scale_ridx_b; end
            endcase
            if (scale_ridx_a !== exp_ra || scale_ridx_b !== exp_rb) begin
                errors = errors + 1;
                if (errors <= 20) $display("[LOI] chi so scale: item %0d op=%0d ra=%0d (ky vong %0d) rb=%0d (ky vong %0d)",
                                            idx, u_op[idx], scale_ridx_a, exp_ra, scale_ridx_b, exp_rb);
            end
            checked_idx = checked_idx + 1;
            if (u_kind[idx] == 1'b0) begin
                if (scale_we !== 1'b0) begin
                    errors = errors + 1;
                    if (errors <= 20) $display("[LOI] scale_we = 1 o lenh khong ghi scale: item %0d op=%0d", idx, u_op[idx]);
                end
            end else begin
                if (scale_we !== 1'b1 || scale_wdata !== u_exp[idx][7:0] || scale_widx !== u_f7[idx][2:0]) begin
                    errors = errors + 1;
                    if (errors <= 20)
                        $display("[LOI] ghi scale: item %0d op=%0d we=%b widx=%0d wdata=%02h (ky vong idx=%0d data=%02h)",
                                 idx, u_op[idx], scale_we, scale_widx, scale_wdata, u_f7[idx][2:0], u_exp[idx][7:0]);
                end
                checked_scale = checked_scale + 1;
            end
        end
    endtask

    // ---- kiem tra tang X3 cua mot lenh: result
    task check_x3(input integer idx);
        begin
            if (u_kind[idx] == 1'b0) begin
                if (result !== u_exp[idx]) begin
                    errors = errors + 1;
                    if (errors <= 20)
                        $display("[LOI] item %0d op=%0d f7=%02h rs1=%08h rs2=%08h acc=%08h Sa=%02h Sb=%02h : result=%08h ky vong=%08h",
                                 idx, u_op[idx], u_f7[idx], u_rs1[idx], u_rs2[idx], u_acc[idx], u_sa[idx], u_sb[idx], result, u_exp[idx]);
                end
                checked_result = checked_result + 1;
            end
        end
    endtask

    // ---- chay mot luot: mode 0 = dung thu tu, moi chu ky mot lenh
    //                     mode 1 = hoan vi gia ngau nhien, xen bong (valid = 0, dau vao rac) cu 4 chu ky mot lan
    // hist_idx/hist_bub[c] = lenh (hoac bong) nap o tang E tai chu ky c.
    localparam LAT = 4;                                 // chu ky tu E toi X3
    integer hist_idx [0:NMAX*2];
    reg     hist_bub [0:NMAX*2];
    integer cyc, issued, last_issue, perm_step, cur_idx, hm, hx;
    reg     cur_is_bubble;
    task run_pass(input integer mode);
        begin
            issued = 0;  last_issue = 0;
            perm_step = 7919;                                  // nguyen to, nguyen to cung nhau voi n_items
            while (n_items % perm_step == 0) perm_step = perm_step + 2;
            cyc = 0;
            while (issued < n_items || cyc <= last_issue + LAT) begin
                @(negedge clk);
                // tang M cua lenh nap o chu ky truoc: cung cap gia tri scale
                if (cyc >= 1 && !hist_bub[cyc-1]) begin
                    scale_a = u_sa[hist_idx[cyc-1]];  scale_b = u_sb[hist_idx[cyc-1]];
                end else begin
                    lfsr = next_rand(lfsr);  scale_a = lfsr[7:0];  scale_b = lfsr[15:8];
                end
                // tang E: nap lenh moi hoac bong
                cur_is_bubble = (issued >= n_items) || (mode == 1 && (cyc % 4) == 3);
                if (cur_is_bubble) begin
                    lfsr = next_rand(lfsr);
                    valid = 1'b0;  funct3 = (lfsr[19:17] == 3'b111) ? OP_DOT : lfsr[19:17];  funct7 = lfsr[14:8];   // bong mang lenh bat ky (khac 7)
                    rs1 = lfsr;  rs2 = ~lfsr;  acc = lfsr ^ 32'hA5A5A5A5;
                    cur_idx = 0;
                end else begin
                    cur_idx = (mode == 0) ? issued : ((issued * perm_step + 13) % n_items);
                    valid = 1'b1;  funct3 = u_op[cur_idx];  funct7 = u_f7[cur_idx];
                    rs1 = u_rs1[cur_idx];  rs2 = u_rs2[cur_idx];  acc = u_acc[cur_idx];
                    issued = issued + 1;  last_issue = cyc;
                end
                hist_idx[cyc] = cur_idx;  hist_bub[cyc] = cur_is_bubble;
                // kiem tra truoc posedge ke tiep
                #8;
                hm = cyc - 1;                                  // lenh dang o tang M
                if (hm >= 0) begin
                    if (hist_bub[hm]) begin
                        if (scale_we !== 1'b0) begin
                            errors = errors + 1;
                            if (errors <= 20) $display("[LOI] bong nhung scale_we = 1 (chu ky %0d)", cyc);
                        end
                        checked_bubbles = checked_bubbles + 1;
                    end else begin
                        check_m(hist_idx[hm]);
                    end
                end
                hx = cyc - LAT;                                // lenh dang o tang X3
                if (hx >= 0) begin
                    if (hist_bub[hx]) begin
                        if (result !== 32'b0) begin
                            errors = errors + 1;
                            if (errors <= 20) $display("[LOI] bong nhung result = %08h (chu ky %0d)", result, cyc);
                        end
                    end else begin
                        check_x3(hist_idx[hx]);
                    end
                end
                cyc = cyc + 1;
            end
            // xa pipeline: don bong de cac luot sau khong bi lan ket qua cu
            repeat (LAT + 1) @(negedge clk);
        end
    endtask

    initial begin
        errors = 0;  checked_result = 0;  checked_scale = 0;  checked_bubbles = 0;  checked_idx = 0;
        valid = 1'b0;  funct3 = 3'b0;  funct7 = 7'b0;  rs1 = 32'b0;  rs2 = 32'b0;  acc = 32'b0;
        scale_a = 8'b0;  scale_b = 8'b0;  lfsr = 32'h2468ACE1;
        if (!$value$plusargs("vecdir=%s", vecdir)) vecdir = "../vectors/";
        $readmemh({vecdir, "dot.hex"},     m_dot);
        $readmemh({vecdir, "cvt_mx.hex"},  m_cmx);
        $readmemh({vecdir, "cvt_f32.hex"}, m_cf32);
        $readmemh({vecdir, "amax.hex"},    m_amax);
        $readmemh({vecdir, "sscale.hex"},  m_ssc);
        build_items;
        $display("So lenh hop nhat: %0d (dot %0d, cvt_mx %0d, cvt_f32 %0d, amax %0d, sscale %0d, sget/sset 256 moi loai)",
                 n_items, m_dot[0], m_cmx[0], m_cf32[0], m_amax[0], m_ssc[0]);
        repeat (3) @(negedge clk);
        rst_n = 1'b1;
        run_pass(0);
        $display("Luot 1 (dung thu tu, back-to-back): loi tich luy = %0d", errors);
        run_pass(1);
        $display("Luot 2 (hoan vi + bong): loi tich luy = %0d", errors);
        $display("Da kiem tra: %0d ket qua, %0d ghi scale, %0d bong, %0d chi so scale", checked_result, checked_scale, checked_bubbles, checked_idx);
        if (errors == 0) $display("PASS: mxfp4_unit khop bit-exact voi golden");
        else             $display("FAIL: %0d loi", errors);
        $finish;
    end

endmodule
