module Control_Unit (
    input clk, rst_n,
    input logic [6:0]  Op,
    input logic [2:0]  funct3,
    input logic [6:0]  funct7,        // MXFP4: giai ma custom-0
    input logic [4:0]  Rs2field, Rdfield,   // MXFP4: instrD[24:20], instrD[11:7] (custom-1: chi so scale + bit du tru)
    input logic funct7b5, ZeroE, SignE, LtE, LtuE, FlushE,
    output logic RegWriteM, RegWriteW, MemWriteM, ALUSrcAE,PCJalSrcE,
    output logic [1:0]  ResultSrcW, ALUSrcBE, ResultSrcE,
    output logic PCSrcE,             
    output logic [2:0]  ImmSrcD,
    output logic [3:0]  ALUControlE,
    // MXFP4
    output logic MXValidE, UsesRdSrcD, ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW,
    output logic RegWriteD,                              // MXFP4: lenh khong phai MX ghi GPR (de phat hien xung dot cong ghi va WAW)
    output logic MXWriteE, MXWriteM, MXWriteX1, MXWriteX2, MXWriteX3,   // MXFP4: lenh MX ghi GPR dang o tang E/M/X1/X2/X3
    output logic ScaleStoreM, ScaleLoadW,     // mx.sts o tang M, mx.lds o tang W
    output logic [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW
);

    logic RegWriteE, JumpD, JumpE, BranchD, BranchE, ALUSrcAD, MemWriteD, MemWriteE;
    logic SignOp, ZeroOp, BranchOp;        
    wire [1:0] ALUOpD, ResultSrcD, ALUSrcBD;
    reg [1:0] ResultSrcM;
    reg [3:0] ALUControlD;
    reg [2:0] funct3E;   // funct3 cua lenh o tang EX (dung cho branch)

    reg [13:0] control_signal;
    assign {RegWriteD, ImmSrcD, ALUSrcAD, ALUSrcBD, MemWriteD, ResultSrcD, BranchD, ALUOpD, JumpD} = control_signal;

    // ===== MXFP4: giai ma custom-0 (opcode 0x0B). Bit du tru khac 0 -> illegal (khong tac dung kien truc). MXFP4: funct3 = 111 chi hop le khi funct7 = 0 va rs2 = x0 (mx.fadd), con lai illegal.
    logic MXLegalD, IllegalD, MXWritesGprD, UsesRdSrcRaw, ScaleReadARaw, ScaleReadBRaw, ScaleWriteRaw;
    logic [2:0] ScaleIdxD, ScaleIdxARaw;
    logic [13:0] MXCtrlD;
    always_comb begin
        MXLegalD = 1'b0; MXWritesGprD = 1'b0; UsesRdSrcRaw = 1'b0;
        ScaleReadARaw = 1'b0; ScaleReadBRaw = 1'b0; ScaleWriteRaw = 1'b0;
        ScaleIdxARaw = funct7[2:0];
        if (Op == 7'b0001011) begin
            case (funct3)
                3'b000: begin MXLegalD = ~funct7[6];           MXWritesGprD = 1'b1; UsesRdSrcRaw = 1'b1; ScaleReadARaw = 1'b1; ScaleReadBRaw = 1'b1; end   // mx.dot
                3'b001: begin MXLegalD = (funct7[6:5] == 2'b0); MXWritesGprD = 1'b1; UsesRdSrcRaw = 1'b1; ScaleReadARaw = 1'b1; ScaleIdxARaw = funct7[4:2]; end // mx.cvt.mx
                3'b010: begin MXLegalD = ~funct7[6];           MXWritesGprD = 1'b1; ScaleReadARaw = 1'b1; ScaleIdxARaw = funct7[5:3]; end                 // mx.cvt.f32
                3'b011: begin MXLegalD = (funct7 == 7'b0);     MXWritesGprD = 1'b1; UsesRdSrcRaw = 1'b1; end                                              // mx.amax
                3'b100: begin MXLegalD = (funct7[6:3] == 4'b0); ScaleWriteRaw = 1'b1; end                                                                 // mx.sscale
                3'b101: begin MXLegalD = (funct7[6:3] == 4'b0); MXWritesGprD = 1'b1; ScaleReadARaw = 1'b1; end                                            // mx.sget
                3'b110: begin MXLegalD = (funct7[6:3] == 4'b0); ScaleWriteRaw = 1'b1; end                                                                 // mx.sset
                3'b111: begin MXLegalD = (funct7 == 7'b0) & (Rs2field == 5'b0); MXWritesGprD = 1'b1; UsesRdSrcRaw = 1'b1; end                       // mx.fadd (rd = rd + rs1, FP32 RNE); rs2 phai la x0
                default: MXLegalD = 1'b0;
            endcase
        end
    end
    // ===== MXFP4: giai ma custom-1 (opcode 0x2B): mx.lds (funct3 100, rd[4:3]=0), mx.sts (funct3 000, rs2[4:3]=0), con lai illegal
    wire C1     = (Op == 7'b0101011);
    wire C1Lds  = C1 & (funct3 == 3'b100) & (Rdfield[4:3]  == 2'b00);
    wire C1Sts  = C1 & (funct3 == 3'b000) & (Rs2field[4:3] == 2'b00);
    wire C1Illegal = C1 & ~C1Lds & ~C1Sts;
    assign IllegalD      = ((Op == 7'b0001011) & ~MXLegalD) | C1Illegal;
    assign UsesRdSrcD    = UsesRdSrcRaw   & MXLegalD;
    assign ScaleReadAD   = (ScaleReadARaw & MXLegalD) | C1Sts;
    assign ScaleReadBD   = ScaleReadBRaw  & MXLegalD;
    wire   ScaleWriteD   = (ScaleWriteRaw & MXLegalD) | C1Lds;
    assign ScaleIdxAD    = C1Sts ? Rs2field[2:0] : ScaleIdxARaw;
    assign ScaleIdxBD    = funct7[5:3];
    // chi so scale di theo pipeline: sscale/sset = ghi; mx.lds = ghi; mx.sts = chi so doc o tang M
    assign ScaleIdxD     = C1Lds ? Rdfield[2:0] : C1Sts ? Rs2field[2:0] : funct7[2:0];
    // MXFP4 (kien truc B): lenh MX ghi GPR KHONG di qua thanh ghi M->W chinh (RegWrite = 0 o pipeline chinh).
    // Ket qua di qua kenh rieng X1, X2, X3 roi vao tang W. rd = x0 khong tao tag (khong ghi, khong gay hazard).
    //                     RegWrite ImmSrc ALUSrcA ALUSrcB MemWrite ResultSrc Branch ALUOp Jump
    assign MXCtrlD       = 14'b0_000_0_00_0_00_0_00_0;
    wire   MXWriteD      = MXLegalD & MXWritesGprD & (Rdfield != 5'b0);

    always_comb begin
       case (Op)
            7'b0000011: control_signal = 14'b1_000_0_01_0_01_0_00_0; // lw
            7'b0100011: control_signal = 14'b0_001_0_01_1_00_0_00_0; // sw
            7'b0110011: control_signal = 14'b1_xxx_0_00_0_00_0_10_0; // R
            7'b1100011: control_signal = 14'b0_010_0_00_0_00_1_01_0; // B
            7'b0010011: control_signal = 14'b1_000_0_01_0_00_0_10_0; // I
            7'b1101111: control_signal = 14'b1_011_0_00_0_10_0_00_1; // jal
            7'b0010111: control_signal = 14'b1_100_1_10_0_00_0_00_0; // auipc
            7'b0110111: control_signal = 14'b1_100_1_01_0_00_0_00_0; // lui
            7'b1100111: control_signal = 14'b1_000_0_01_0_10_0_00_1; // jalr
            7'b0001011: control_signal = MXCtrlD;                     // MXFP4 custom-0
            //                          RegWrite ImmSrc ALUSrcA ALUSrcB MemWrite ResultSrc Branch ALUOp Jump
            7'b0101011: control_signal = C1Lds ? 14'b0_000_0_01_0_00_0_00_0 :   // mx.lds: dia chi rs1+imm (I), khong ghi GPR, ResultSrc 00
                                         C1Sts ? 14'b0_001_0_01_1_00_0_00_0 :   // mx.sts: dia chi rs1+imm (S), MemWrite
                                                 14'b0_000_0_00_0_00_0_00_0;    // illegal: khong tac dung
            default   : control_signal = 14'b0_000_0_00_0_00_0_00_0; // safe
        endcase
    end
	 
    wire RtypeSub = funct7b5 & Op[5];
    always_comb begin
        unique case (ALUOpD)
            2'b00: ALUControlD = 4'b0000;               // add 
            2'b01: ALUControlD = 4'b0001;               // sub 
            default: begin                               // R/I
                case (funct3)
                    3'b000: ALUControlD = RtypeSub ? 4'b0001 : 4'b0000; // sub / add/addi
                    3'b001: ALUControlD = 4'b0100; // sll/slli
                    3'b010: ALUControlD = 4'b0101; // slt/slti
                    3'b011: ALUControlD = 4'b1000; // sltu/sltiu
                    3'b100: ALUControlD = 4'b0110; // xor/xori
                    3'b101: ALUControlD = (~funct7b5) ? 4'b0111 : 4'b1111; // srl/srai
                    3'b110: ALUControlD = 4'b0011; // or/ori 
                    3'b111: ALUControlD = 4'b0010; // and/andi
                    default: ALUControlD = 4'b0000;
                endcase
            end
        endcase
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n ) begin
            RegWriteE  <= 1'b0;
            ResultSrcE <= 2'b00;
            MemWriteE  <= 1'b0;
            JumpE      <= 1'b0;
            BranchE    <= 1'b0;
            ALUControlE<= 4'b0000;
            ALUSrcAE   <= 1'b0;
            ALUSrcBE   <= 2'b00;
            funct3E    <= 3'b000;
            PCJalSrcE  <= 1'b0;
			end else if (FlushE) begin
            RegWriteE  <= 1'b0;
            ResultSrcE <= 2'b00;
            MemWriteE  <= 1'b0;
            JumpE      <= 1'b0;
            BranchE    <= 1'b0;
            ALUControlE<= 4'b0000;
            ALUSrcAE   <= 1'b0;
            ALUSrcBE   <= 2'b00;
            funct3E    <= 3'b000;
            PCJalSrcE  <= 1'b0;
			end else begin
            RegWriteE  <= RegWriteD;
            ResultSrcE <= ResultSrcD;
            MemWriteE  <= MemWriteD;
            JumpE      <= JumpD;
            BranchE    <= BranchD;
            ALUControlE<= ALUControlD;
            ALUSrcAE   <= ALUSrcAD;
            ALUSrcBE   <= ALUSrcBD;
            funct3E    <= funct3;
            PCJalSrcE  <= (Op == 7'b1100111);   // jalr, da dua vao tang EX
        end
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            RegWriteM  <= 1'b0;
            ResultSrcM <= 2'b00;
            MemWriteM  <= 1'b0;
        end else begin
            RegWriteM  <= RegWriteE;
            ResultSrcM <= ResultSrcE;
            MemWriteM  <= MemWriteE;
        end
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            RegWriteW  <= 1'b0;
            ResultSrcW <= 2'b00;
        end else begin
            // MXFP4: ket qua MX vao W tu kenh rieng (ResultSrcW = 11 chon MXResultW). Quy tac xung dot dam bao khong co
            // lenh that su ghi GPR o M cung chu ky (lenh o M co the la lenh ghi x0, bi bo di).
            RegWriteW  <= RegWriteM | MXWriteX3;
            ResultSrcW <= MXWriteX3 ? 2'b11 : ResultSrcM;
        end
    end

	// Quyet dinh branch o tang EX, dung funct3E (khong phai funct3 o tang D)
	always_comb begin
		case (funct3E)
			3'b000:  BranchOp = ZeroE;    // beq
			3'b001:  BranchOp = ~ZeroE;   // bne
			3'b100:  BranchOp = LtE;      // blt
			3'b101:  BranchOp = ~LtE;     // bge
			3'b110:  BranchOp = LtuE;     // bltu
			3'b111:  BranchOp = ~LtuE;    // bgeu
			default: BranchOp = 1'b0;
		endcase
	end
	assign PCSrcE = (BranchE & BranchOp) | JumpE;

    // ===== MXFP4: thanh ghi pipeline cua tin hieu MX (tang E bi flush cung dieu kien voi tin hieu goc)
    reg IllegalE, ScaleStoreE, ScaleLoadE, ScaleLoadM;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0; MXWriteE <= 1'b0;
        end else if (FlushE) begin
            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0; MXWriteE <= 1'b0;
        end else begin
            MXValidE <= MXLegalD; ScaleWriteE <= ScaleWriteD; ScaleIdxE <= ScaleIdxD; IllegalE <= IllegalD;
            ScaleStoreE <= C1Sts; ScaleLoadE <= C1Lds; MXWriteE <= MXWriteD;
        end
    end
    // MXFP4: cac tang sau cua khoi MX khong bao gio stall hay flush; lenh MX da vao E se di het M, X1, X2, X3 roi toi W.
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            MXWriteM <= 1'b0; MXWriteX1 <= 1'b0; MXWriteX2 <= 1'b0; MXWriteX3 <= 1'b0;
        end else begin
            MXWriteM <= MXWriteE; MXWriteX1 <= MXWriteM; MXWriteX2 <= MXWriteX1; MXWriteX3 <= MXWriteX2;
        end
    end
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            ScaleWriteM <= 1'b0; ScaleIdxM <= 3'b0; ScaleWriteW <= 1'b0; ScaleIdxW <= 3'b0;
            ScaleStoreM <= 1'b0; ScaleLoadM <= 1'b0; ScaleLoadW <= 1'b0;
        end else begin
            ScaleWriteM <= ScaleWriteE; ScaleIdxM <= ScaleIdxE; ScaleWriteW <= ScaleWriteM; ScaleIdxW <= ScaleIdxM;
            ScaleStoreM <= ScaleStoreE; ScaleLoadM <= ScaleLoadE; ScaleLoadW <= ScaleLoadM;
        end
    end

    // Co sticky: bat khi lenh illegal (opcode 0x0B) den tang E (lenh o E khong bi squash). Khong halt, khong trap.
    // Testbench doc bang tham chieu phan cap dut.rv.control_unit.illegal_seen.
    reg illegal_seen;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)        illegal_seen <= 1'b0;
        else if (IllegalE) illegal_seen <= 1'b1;
    end
endmodule