import sys
sys.path.insert(0, '/home/claude/work/repo/mx/tools')
from patch_lib import patch
R = '/home/claude/work/repo/'

# ------------------------------------------------------------------ scale_regfile.sv (LF, file moi cua toi)
p = R + 'mx/rtl/scale_regfile.sv'
s = open(p).read()
s = s.replace("    input  [2:0] ridx_a, ridx_b,\n    output [7:0] rdata_a, rdata_b\n",
              "    input  [2:0] ridx_a, ridx_b,\n    output [7:0] rdata_a, rdata_b,\n    input  [2:0] ridx_s,          // cong doc thu 3, cho mx.sts (doc o tang M)\n    output [7:0] rdata_s\n")
s = s.replace("// 2 cong doc to hop (doc o tang M)", "// 3 cong doc to hop (doc o tang M: 2 cho khoi MX, 1 cho mx.sts)")
s = s.replace("    assign rdata_b = sr[ridx_b];\n", "    assign rdata_b = sr[ridx_b];\n    assign rdata_s = sr[ridx_s];\n")
open(p, 'w').write(s)

# ------------------------------------------------------------------ Control_Unit.sv
patch(R + 'Control_Unit.sv', [
    ("    input logic [6:0]  funct7,        // MXFP4: giai ma custom-0\n",
     "    input logic [6:0]  funct7,        // MXFP4: giai ma custom-0\n"
     "    input logic [4:0]  Rs2field, Rdfield,   // MXFP4: instrD[24:20], instrD[11:7] (custom-1: chi so scale + bit du tru)\n"),
    ("    output logic [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW\n);\n",
     "    output logic ScaleStoreM, ScaleLoadW,     // mx.sts o tang M, mx.lds o tang W\n"
     "    output logic [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW\n);\n"),
    ("    assign IllegalD      = (Op == 7'b0001011) & ~MXLegalD;\n",
     "    // ===== MXFP4: giai ma custom-1 (opcode 0x2B): mx.lds (funct3 100, rd[4:3]=0), mx.sts (funct3 000, rs2[4:3]=0), con lai illegal\n"
     "    wire C1     = (Op == 7'b0101011);\n"
     "    wire C1Lds  = C1 & (funct3 == 3'b100) & (Rdfield[4:3]  == 2'b00);\n"
     "    wire C1Sts  = C1 & (funct3 == 3'b000) & (Rs2field[4:3] == 2'b00);\n"
     "    wire C1Illegal = C1 & ~C1Lds & ~C1Sts;\n"
     "    assign IllegalD      = ((Op == 7'b0001011) & ~MXLegalD) | C1Illegal;\n"),
    ("    assign ScaleReadAD   = ScaleReadARaw  & MXLegalD;\n",
     "    assign ScaleReadAD   = (ScaleReadARaw & MXLegalD) | C1Sts;\n"),
    ("    wire   ScaleWriteD   = ScaleWriteRaw  & MXLegalD;\n",
     "    wire   ScaleWriteD   = (ScaleWriteRaw & MXLegalD) | C1Lds;\n"),
    ("    assign ScaleIdxAD    = ScaleIdxARaw;\n",
     "    assign ScaleIdxAD    = C1Sts ? Rs2field[2:0] : ScaleIdxARaw;\n"),
    ("    assign ScaleIdxD     = funct7[2:0];\n",
     "    // chi so scale di theo pipeline: sscale/sset = ghi; mx.lds = ghi; mx.sts = chi so doc o tang M\n"
     "    assign ScaleIdxD     = C1Lds ? Rdfield[2:0] : C1Sts ? Rs2field[2:0] : funct7[2:0];\n"),
    ("            7'b0001011: control_signal = MXCtrlD;                     // MXFP4 custom-0\n",
     "            7'b0001011: control_signal = MXCtrlD;                     // MXFP4 custom-0\n"
     "            //                          RegWrite ImmSrc ALUSrcA ALUSrcB MemWrite ResultSrc Branch ALUOp Jump\n"
     "            7'b0101011: control_signal = C1Lds ? 14'b0_000_0_01_0_00_0_00_0 :   // mx.lds: dia chi rs1+imm (I), khong ghi GPR, ResultSrc 00\n"
     "                                         C1Sts ? 14'b0_001_0_01_1_00_0_00_0 :   // mx.sts: dia chi rs1+imm (S), MemWrite\n"
     "                                                 14'b0_000_0_00_0_00_0_00_0;    // illegal: khong tac dung\n"),
    ("    reg IllegalE;\n"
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
     "    end\n",
     "    reg IllegalE, ScaleStoreE, ScaleLoadE, ScaleLoadM;\n"
     "    always_ff @(posedge clk or negedge rst_n) begin\n"
     "        if (!rst_n) begin\n"
     "            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;\n"
     "        end else if (FlushE) begin\n"
     "            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;\n"
     "        end else begin\n"
     "            MXValidE <= MXLegalD; ScaleWriteE <= ScaleWriteD; ScaleIdxE <= ScaleIdxD; IllegalE <= IllegalD;\n"
     "            ScaleStoreE <= C1Sts; ScaleLoadE <= C1Lds;\n"
     "        end\n"
     "    end\n"
     "    always_ff @(posedge clk or negedge rst_n) begin\n"
     "        if (!rst_n) begin\n"
     "            ScaleWriteM <= 1'b0; ScaleIdxM <= 3'b0; ScaleWriteW <= 1'b0; ScaleIdxW <= 3'b0;\n"
     "            ScaleStoreM <= 1'b0; ScaleLoadM <= 1'b0; ScaleLoadW <= 1'b0;\n"
     "        end else begin\n"
     "            ScaleWriteM <= ScaleWriteE; ScaleIdxM <= ScaleIdxE; ScaleWriteW <= ScaleWriteM; ScaleIdxW <= ScaleIdxM;\n"
     "            ScaleStoreM <= ScaleStoreE; ScaleLoadM <= ScaleLoadE; ScaleLoadW <= ScaleLoadM;\n"
     "        end\n"
     "    end\n"),
])

# ------------------------------------------------------------------ Datapath.sv
patch(R + 'Datapath.sv', [
    ("    input logic [2:0] ScaleIdxW,                     // MXFP4\n",
     "    input logic [2:0] ScaleIdxM, ScaleIdxW,          // MXFP4\n"
     "    input logic ScaleStoreM, ScaleLoadW,              // MXFP4: mx.sts o M, mx.lds o W\n"),
    ("\treg  [7:0]  ScaleDataW;\n",
     "\treg  [7:0]  ScaleDataW;\n"
     "\twire [7:0]  scale_s;\n"
     "\twire [31:0] WriteDataSelM;\n"),
    ("        .we(ScaleWriteW), .widx(ScaleIdxW), .wdata(ScaleDataW),\n"
     "        .ridx_a(scale_ridx_a), .ridx_b(scale_ridx_b),\n"
     "        .rdata_a(scale_a), .rdata_b(scale_b)\n"
     "    );\n",
     "        // mx.lds ghi byte vua doc tu bo nho (ReadDataW[7:0], nhanh lbu da zero-extend); sscale/sset/... ghi byte tu khoi MX\n"
     "        .we(ScaleWriteW), .widx(ScaleIdxW), .wdata(ScaleLoadW ? ReadDataW[7:0] : ScaleDataW),\n"
     "        .ridx_a(scale_ridx_a), .ridx_b(scale_ridx_b),\n"
     "        .rdata_a(scale_a), .rdata_b(scale_b),\n"
     "        .ridx_s(ScaleIdxM), .rdata_s(scale_s)\n"
     "    );\n"),
    ("            2'b00:   WriteDataM = {4{WriteDataRawM[7:0]}};\n"
     "            2'b01:   WriteDataM = {2{WriteDataRawM[15:0]}};\n"
     "            default: WriteDataM = WriteDataRawM;\n",
     "            2'b00:   WriteDataM = {4{WriteDataSelM[7:0]}};\n"
     "            2'b01:   WriteDataM = {2{WriteDataSelM[15:0]}};\n"
     "            default: WriteDataM = WriteDataSelM;\n"),
    ("    //Store: can chinh du lieu ghi va byte enable theo funct3 (sb, sh, sw)\n",
     "    // MXFP4: mx.sts ghi byte scale doc o tang M (khong dung rs2, vi rs2 chi la chi so scale)\n"
     "    assign WriteDataSelM = ScaleStoreM ? {24'b0, scale_s} : WriteDataRawM;\n"
     "\n"
     "    //Store: can chinh du lieu ghi va byte enable theo funct3 (sb, sh, sw)\n"),
])

# ------------------------------------------------------------------ riscv_32i.sv
patch(R + 'riscv_32i.sv', [
    ("    wire [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW;",
     "    wire ScaleStoreM, ScaleLoadW;\n    wire [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW;"),
    ("        .funct7(instrD[31:25]),\n",
     "        .funct7(instrD[31:25]),\n        .Rs2field(instrD[24:20]),\n        .Rdfield(instrD[11:7]),\n"),
    ("        .ScaleIdxW(ScaleIdxW)\n    );\n\n    Hazard_Unit hazard_unit (",
     "        .ScaleIdxW(ScaleIdxW),\n        .ScaleStoreM(ScaleStoreM),\n        .ScaleLoadW(ScaleLoadW)\n    );\n\n    Hazard_Unit hazard_unit ("),
    ("        .ScaleIdxW(ScaleIdxW)\n    );\n\nendmodule",
     "        .ScaleIdxM(ScaleIdxM),\n        .ScaleIdxW(ScaleIdxW),\n        .ScaleStoreM(ScaleStoreM),\n        .ScaleLoadW(ScaleLoadW)\n    );\n\nendmodule"),
])
print('OK')
