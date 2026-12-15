import sys
sys.path.insert(0, '/home/claude/work/repo/mx/tools')
from patch_lib import patch
R = '/home/claude/work/repo/'

# ------------------------------------------------------------------ regfile.sv
patch(R + 'regfile.sv', [
    ("    input logic [4:0] a1, a2, a3,\n",
     "    input logic [4:0] a1, a2, a3,\n    input logic [4:0] a4,                 // MXFP4: cong doc thu 3 (toan hang acc = rd)\n"),
    ("    output logic [31:0] rd1, rd2\n",
     "    output logic [31:0] rd1, rd2,\n    output logic [31:0] rd4               // MXFP4\n"),
    ("        rd2 <= (a2 != 0) ? ((we3 && a3 == a2) ? wd3 : rf[a2]) : 0;\n",
     "        rd2 <= (a2 != 0) ? ((we3 && a3 == a2) ? wd3 : rf[a2]) : 0;\n"
     "        rd4 <= (a4 != 0) ? ((we3 && a3 == a4) ? wd3 : rf[a4]) : 0;   // MXFP4\n"),
])

# ------------------------------------------------------------------ Hazard_Unit.sv
patch(R + 'Hazard_Unit.sv', [
    ("    input [1:0] ResultSrcE,\n    output reg [1:0] ForwardAE, ForwardBE,\n",
     "    input [1:0] ResultSrcE,\n"
     "    // MXFP4\n"
     "    input [4:0] RdD,\n"
     "    input UsesRdSrcD,\n"
     "    input ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW,\n"
     "    input [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW,\n"
     "    output reg [1:0] ForwardAE, ForwardBE, ForwardCE,\n"),
    ("    wire lwStall;\n",
     "    wire lwStall, scaleStall;\n"),
    ("    assign lwStall = (ResultSrcE[0] == 1) & ((RdE == Rs1D) | (RdE == Rs2D));\n"
     "    assign StallF = lwStall;\n"
     "    assign StallD = lwStall;\n",
     "    // MXFP4: ForwardCE chon toan hang acc (rd) cua mx.dot/mx.cvt.mx/mx.amax; rd cua lenh o E chinh la chi so nguon\n"
     "    always @(*) begin\n"
     "        ForwardCE = 2'b00;\n"
     "        if ((RdE == RdM) & RegWriteM & (RdE != 0))      ForwardCE = 2'b10;\n"
     "        else if ((RdE == RdW) & RegWriteW & (RdE != 0)) ForwardCE = 2'b01;\n"
     "    end\n"
     "\n"
     "    // MXFP4: lenh o E co ResultSrcE[0] = 1 (load hoac ket qua MX) chua co du lieu o dau M, nen them dieu kien rd lam nguon\n"
     "    assign lwStall = (ResultSrcE[0] == 1) & ((RdE == Rs1D) | (RdE == Rs2D) | (UsesRdSrcD & (RdE == RdD) & (RdE != 0)));\n"
     "\n"
     "    // MXFP4: scoreboard scale, stall khi lenh o D doc thanh ghi scale (cung chi so) ma lenh ghi o E/M/W chua xong.\n"
     "    // ~PCSrcE: khi branch/jump o E dang taken thi stall se thang flush va lam mat nhanh, nen khong stall.\n"
     "    wire hitE = ScaleWriteE & ((ScaleIdxE == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxE == ScaleIdxBD)));\n"
     "    wire hitM = ScaleWriteM & ((ScaleIdxM == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxM == ScaleIdxBD)));\n"
     "    wire hitW = ScaleWriteW & ((ScaleIdxW == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxW == ScaleIdxBD)));\n"
     "    assign scaleStall = ScaleReadAD & (hitE | hitM | hitW) & ~PCSrcE;\n"
     "\n"
     "    assign StallF = lwStall | scaleStall;\n"
     "    assign StallD = lwStall | scaleStall;\n"),
    ("    assign FlushE = lwStall | PCSrcE; //PCJalSrcE;\n",
     "    assign FlushE = lwStall | scaleStall | PCSrcE; //PCJalSrcE;\n"),
])

# ------------------------------------------------------------------ Control_Unit.sv
patch(R + 'Control_Unit.sv', [
    ("    input logic [2:0]  funct3,\n    input logic funct7b5, ZeroE, SignE, LtE, LtuE, FlushE,\n",
     "    input logic [2:0]  funct3,\n    input logic [6:0]  funct7,        // MXFP4: giai ma custom-0\n    input logic funct7b5, ZeroE, SignE, LtE, LtuE, FlushE,\n"),
    ("    output logic [3:0]  ALUControlE\n);\n",
     "    output logic [3:0]  ALUControlE,\n"
     "    // MXFP4\n"
     "    output logic MXValidE, UsesRdSrcD, ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW,\n"
     "    output logic [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW\n"
     ");\n"),
    ("    always_comb begin\n       case (Op)\n",
     "    // ===== MXFP4: giai ma custom-0 (opcode 0x0B). Bit du tru khac 0 hoac funct3 = 111 -> illegal (khong tac dung kien truc).\n"
     "    logic MXLegalD, IllegalD, MXWritesGprD, UsesRdSrcRaw, ScaleReadARaw, ScaleReadBRaw, ScaleWriteRaw;\n"
     "    logic [2:0] ScaleIdxD, ScaleIdxARaw;\n"
     "    logic [13:0] MXCtrlD;\n"
     "    always_comb begin\n"
     "        MXLegalD = 1'b0; MXWritesGprD = 1'b0; UsesRdSrcRaw = 1'b0;\n"
     "        ScaleReadARaw = 1'b0; ScaleReadBRaw = 1'b0; ScaleWriteRaw = 1'b0;\n"
     "        ScaleIdxARaw = funct7[2:0];\n"
     "        if (Op == 7'b0001011) begin\n"
     "            case (funct3)\n"
     "                3'b000: begin MXLegalD = ~funct7[6];           MXWritesGprD = 1'b1; UsesRdSrcRaw = 1'b1; ScaleReadARaw = 1'b1; ScaleReadBRaw = 1'b1; end   // mx.dot\n"
     "                3'b001: begin MXLegalD = (funct7[6:5] == 2'b0); MXWritesGprD = 1'b1; UsesRdSrcRaw = 1'b1; ScaleReadARaw = 1'b1; ScaleIdxARaw = funct7[4:2]; end // mx.cvt.mx\n"
     "                3'b010: begin MXLegalD = ~funct7[6];           MXWritesGprD = 1'b1; ScaleReadARaw = 1'b1; ScaleIdxARaw = funct7[5:3]; end                 // mx.cvt.f32\n"
     "                3'b011: begin MXLegalD = (funct7 == 7'b0);     MXWritesGprD = 1'b1; UsesRdSrcRaw = 1'b1; end                                              // mx.amax\n"
     "                3'b100: begin MXLegalD = (funct7[6:3] == 4'b0); ScaleWriteRaw = 1'b1; end                                                                 // mx.sscale\n"
     "                3'b101: begin MXLegalD = (funct7[6:3] == 4'b0); MXWritesGprD = 1'b1; ScaleReadARaw = 1'b1; end                                            // mx.sget\n"
     "                3'b110: begin MXLegalD = (funct7[6:3] == 4'b0); ScaleWriteRaw = 1'b1; end                                                                 // mx.sset\n"
     "                default: MXLegalD = 1'b0;\n"
     "            endcase\n"
     "        end\n"
     "    end\n"
     "    assign IllegalD      = (Op == 7'b0001011) & ~MXLegalD;\n"
     "    assign UsesRdSrcD    = UsesRdSrcRaw   & MXLegalD;\n"
     "    assign ScaleReadAD   = ScaleReadARaw  & MXLegalD;\n"
     "    assign ScaleReadBD   = ScaleReadBRaw  & MXLegalD;\n"
     "    wire   ScaleWriteD   = ScaleWriteRaw  & MXLegalD;\n"
     "    assign ScaleIdxAD    = ScaleIdxARaw;\n"
     "    assign ScaleIdxBD    = funct7[5:3];\n"
     "    assign ScaleIdxD     = funct7[2:0];\n"
     "    //                     RegWrite ImmSrc ALUSrcA ALUSrcB MemWrite ResultSrc Branch ALUOp Jump\n"
     "    assign MXCtrlD       = (MXLegalD & MXWritesGprD) ? 14'b1_000_0_00_0_11_0_00_0 : 14'b0_000_0_00_0_00_0_00_0;\n"
     "\n"
     "    always_comb begin\n       case (Op)\n"),
    ("            default   : control_signal = 14'b0_000_0_00_0_00_0_00_0; // safe\n",
     "            7'b0001011: control_signal = MXCtrlD;                     // MXFP4 custom-0\n"
     "            default   : control_signal = 14'b0_000_0_00_0_00_0_00_0; // safe\n"),
    ("\tassign PCSrcE = (BranchE & BranchOp) | JumpE;\n",
     "\tassign PCSrcE = (BranchE & BranchOp) | JumpE;\n"
     "\n"
     "    // ===== MXFP4: thanh ghi pipeline cua tin hieu MX (tang E bi flush cung dieu kien voi tin hieu goc)\n"
     "    reg IllegalE;\n"
     "    always_ff @(posedge clk or negedge rst_n) begin\n"
     "        if (!rst_n) begin\n"
     "            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0;\n"
     "        end else if (FlushE) begin\n"
     "            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0;\n"
     "        end else begin\n"
     "            MXValidE <= MXLegalD; ScaleWriteE <= ScaleWriteD; ScaleIdxE <= ScaleIdxD; IllegalE <= IllegalD;\n"
     "        end\n"
     "    end\n"
     "    always_ff @(posedge clk or negedge rst_n) begin\n"
     "        if (!rst_n) begin\n"
     "            ScaleWriteM <= 1'b0; ScaleIdxM <= 3'b0; ScaleWriteW <= 1'b0; ScaleIdxW <= 3'b0;\n"
     "        end else begin\n"
     "            ScaleWriteM <= ScaleWriteE; ScaleIdxM <= ScaleIdxE; ScaleWriteW <= ScaleWriteM; ScaleIdxW <= ScaleIdxM;\n"
     "        end\n"
     "    end\n"
     "\n"
     "    // Co sticky: bat khi lenh illegal (opcode 0x0B) den tang E (lenh o E khong bi squash). Khong halt, khong trap.\n"
     "    // Testbench doc bang tham chieu phan cap dut.rv.control_unit.illegal_seen.\n"
     "    reg illegal_seen;\n"
     "    always_ff @(posedge clk or negedge rst_n) begin\n"
     "        if (!rst_n)        illegal_seen <= 1'b0;\n"
     "        else if (IllegalE) illegal_seen <= 1'b1;\n"
     "    end\n"),
])

# ------------------------------------------------------------------ Datapath.sv
patch(R + 'Datapath.sv', [
    ("    input logic [1:0] ResultSrcW, ALUSrcBE, ForwardAE, ForwardBE,\n",
     "    input logic [1:0] ResultSrcW, ALUSrcBE, ForwardAE, ForwardBE,\n"
     "    input logic [1:0] ForwardCE,                    // MXFP4\n"
     "    input logic MXValidE, ScaleWriteW,               // MXFP4\n"
     "    input logic [2:0] ScaleIdxW,                     // MXFP4\n"),
    ("    output logic [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdM, RdE, RdW,\n",
     "    output logic [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdD, RdM, RdE, RdW,\n"),
    ("\treg [4:0]  RdD;\n",
     "\t// MXFP4: RdD da chuyen thanh cong ra (Hazard_Unit dung de phat hien rd la toan hang nguon)\n"),
    ("\twire [31:0] ALUResultE;\n",
     "\twire [31:0] ALUResultE;\n"
     "\n"
     "\t// MXFP4\n"
     "\twire [31:0] RD3D;\n"
     "\treg  [31:0] RD3E;\n"
     "\treg  [6:0]  funct7E;\n"
     "\twire [31:0] SrcCE;\n"
     "\twire [31:0] MXResultM;\n"
     "\treg  [31:0] MXResultW;\n"
     "\twire [2:0]  scale_ridx_a, scale_ridx_b, mx_scale_widx;\n"
     "\twire [7:0]  scale_a, scale_b, mx_scale_wdata;\n"
     "\twire        mx_scale_we;\n"
     "\treg  [7:0]  ScaleDataW;\n"),
    ("        .rd2(RD2D)\n    );\n",
     "        .rd2(RD2D),\n"
     "        .a4(RdD),              // MXFP4\n"
     "        .rd4(RD3D)\n"
     "    );\n"),
    ("    assign SrcAE = (ForwardAE == 2'b00) ? RD1E :\n",
     "    // MXFP4: thanh ghi ID/EX cho toan hang acc (rd) va funct7; flush cung dieu kien voi cac thanh ghi ID/EX khac\n"
     "    always @(posedge clk or negedge rst_n) begin\n"
     "        if(!rst_n) begin\n"
     "            RD3E <= 0;\n"
     "            funct7E <= 0;\n"
     "        end else if (FlushE) begin\n"
     "            RD3E <= 0;\n"
     "            funct7E <= 0;\n"
     "        end else begin\n"
     "            RD3E <= RD3D;\n"
     "            funct7E <= instrD[31:25];\n"
     "        end\n"
     "    end\n"
     "\n"
     "    assign SrcCE = (ForwardCE == 2'b00) ? RD3E :\n"
     "                   (ForwardCE == 2'b01) ? ResultW :\n"
     "                   (ForwardCE == 2'b10) ? ALUResultM : 32'bx;\n"
     "\n"
     "    assign SrcAE = (ForwardAE == 2'b00) ? RD1E :\n"),
    ("    //IE_IW\n",
     "    // MXFP4: khoi MX. Stage 1 o tang E (rs1, rs2, acc sau forwarding), stage 2 o tang M (doc scale, ket qua to hop).\n"
     "    // Thanh ghi E->M nam ben trong khoi; thanh ghi M->W (MXResultW, ScaleDataW) nam o day.\n"
     "    mxfp4_unit mx_unit (\n"
     "        .clk(clk), .rst_n(rst_n),\n"
     "        .valid(MXValidE), .funct3(funct3E), .funct7(funct7E),\n"
     "        .rs1(SrcAE), .rs2(WriteDataE), .acc(SrcCE),\n"
     "        .scale_a(scale_a), .scale_b(scale_b),\n"
     "        .scale_ridx_a(scale_ridx_a), .scale_ridx_b(scale_ridx_b),\n"
     "        .result(MXResultM),\n"
     "        .scale_we(mx_scale_we), .scale_widx(mx_scale_widx), .scale_wdata(mx_scale_wdata)\n"
     "    );\n"
     "\n"
     "    scale_regfile scale_rf (\n"
     "        .clk(clk), .rst_n(rst_n),\n"
     "        .we(ScaleWriteW), .widx(ScaleIdxW), .wdata(ScaleDataW),\n"
     "        .ridx_a(scale_ridx_a), .ridx_b(scale_ridx_b),\n"
     "        .rdata_a(scale_a), .rdata_b(scale_b)\n"
     "    );\n"
     "\n"
     "    always @(posedge clk or negedge rst_n) begin\n"
     "        if(!rst_n) begin\n"
     "            MXResultW <= 0;\n"
     "            ScaleDataW <= 0;\n"
     "        end else begin\n"
     "            MXResultW <= MXResultM;\n"
     "            ScaleDataW <= mx_scale_wdata;\n"
     "        end\n"
     "    end\n"
     "\n"
     "    //IE_IW\n"),
    ("(ResultSrcW == 2'b10) ? PCPlusW : 2'bxx;",
     "(ResultSrcW == 2'b10) ? PCPlusW :\n"
     "                     (ResultSrcW == 2'b11) ? MXResultW : 2'bxx;"),
])

# ------------------------------------------------------------------ riscv_32i.sv
patch(R + 'riscv_32i.sv', [
    ("wire [31:0]instrD;",
     "wire [31:0]instrD;\n"
     "    // MXFP4\n"
     "    wire [1:0] ForwardCE;\n"
     "    wire MXValidE, UsesRdSrcD, ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW;\n"
     "    wire [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW;"),
    ("        .funct7b5(instrD[30]),\n",
     "        .funct7(instrD[31:25]),\n        .funct7b5(instrD[30]),\n"),
    ("        .PCSrcE(PCSrcE)\n    );\n",
     "        .PCSrcE(PCSrcE),\n"
     "        .MXValidE(MXValidE),\n"
     "        .UsesRdSrcD(UsesRdSrcD),\n"
     "        .ScaleReadAD(ScaleReadAD),\n"
     "        .ScaleReadBD(ScaleReadBD),\n"
     "        .ScaleWriteE(ScaleWriteE),\n"
     "        .ScaleWriteM(ScaleWriteM),\n"
     "        .ScaleWriteW(ScaleWriteW),\n"
     "        .ScaleIdxAD(ScaleIdxAD),\n"
     "        .ScaleIdxBD(ScaleIdxBD),\n"
     "        .ScaleIdxE(ScaleIdxE),\n"
     "        .ScaleIdxM(ScaleIdxM),\n"
     "        .ScaleIdxW(ScaleIdxW)\n"
     "    );\n"),
    ("        .RdE(RdE)\n    );\n",
     "        .RdE(RdE),\n"
     "        .RdD(RdD),\n"
     "        .UsesRdSrcD(UsesRdSrcD),\n"
     "        .ScaleReadAD(ScaleReadAD),\n"
     "        .ScaleReadBD(ScaleReadBD),\n"
     "        .ScaleWriteE(ScaleWriteE),\n"
     "        .ScaleWriteM(ScaleWriteM),\n"
     "        .ScaleWriteW(ScaleWriteW),\n"
     "        .ScaleIdxAD(ScaleIdxAD),\n"
     "        .ScaleIdxBD(ScaleIdxBD),\n"
     "        .ScaleIdxE(ScaleIdxE),\n"
     "        .ScaleIdxM(ScaleIdxM),\n"
     "        .ScaleIdxW(ScaleIdxW),\n"
     "        .ForwardCE(ForwardCE)\n"
     "    );\n"),
    ("        .FlushE(FlushE)\n    );\n",
     "        .FlushE(FlushE),\n"
     "        .RdD(RdD),\n"
     "        .ForwardCE(ForwardCE),\n"
     "        .MXValidE(MXValidE),\n"
     "        .ScaleWriteW(ScaleWriteW),\n"
     "        .ScaleIdxW(ScaleIdxW)\n"
     "    );\n"),
])

# ------------------------------------------------------------------ tb_regfile.sv (chi them cong moi, khong doi hanh vi)
patch(R + 'tb_regfile.sv', [
    ("\t\t.a3(a3),\n", "\t\t.a3(a3),\n\t\t.a4(5'd0),      // MXFP4: cong doc thu 3 khong dung o test nay\n"),
    ("\t\t.rd2(rd2)\n", "\t\t.rd2(rd2),\n\t\t.rd4()\n"),
])
print("OK")
