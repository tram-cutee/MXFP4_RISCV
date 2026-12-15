"""Ap dung kien truc B (Phase 6) len RTL Phase 4. Chay mot lan (moi mau phai khop dung mot lan)."""
import os, sys
sys.path.insert(0, os.path.dirname(__file__))
from patch_lib import patch
R = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))

# ----------------------------------------------------------------------------------------------- Control_Unit
patch(R + '/Control_Unit.sv', [
 ("""    output logic MXValidE, UsesRdSrcD, ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW,
""", """    output logic MXValidE, UsesRdSrcD, ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW,
    output logic RegWriteD,                              // MXFP4: lenh khong phai MX ghi GPR (de phat hien xung dot cong ghi va WAW)
    output logic MXWriteE, MXWriteM, MXWriteX1, MXWriteX2, MXWriteX3,   // MXFP4: lenh MX ghi GPR dang o tang E/M/X1/X2/X3
"""),
 ("    logic RegWriteD, RegWriteE, JumpD,", "    logic RegWriteE, JumpD,"),
 ("""    //                     RegWrite ImmSrc ALUSrcA ALUSrcB MemWrite ResultSrc Branch ALUOp Jump
    assign MXCtrlD       = (MXLegalD & MXWritesGprD) ? 14'b1_000_0_00_0_11_0_00_0 : 14'b0_000_0_00_0_00_0_00_0;
""", """    // MXFP4 (kien truc B): lenh MX ghi GPR KHONG di qua thanh ghi M->W chinh (RegWrite = 0 o pipeline chinh).
    // Ket qua di qua kenh rieng X1, X2, X3 roi vao tang W. rd = x0 khong tao tag (khong ghi, khong gay hazard).
    //                     RegWrite ImmSrc ALUSrcA ALUSrcB MemWrite ResultSrc Branch ALUOp Jump
    assign MXCtrlD       = 14'b0_000_0_00_0_00_0_00_0;
    wire   MXWriteD      = MXLegalD & MXWritesGprD & (Rdfield != 5'b0);
"""),
 ("""            RegWriteW  <= 1'b0;
            ResultSrcW <= 2'b00;
        end else begin
            RegWriteW  <= RegWriteM;
            ResultSrcW <= ResultSrcM;
        end""", """            RegWriteW  <= 1'b0;
            ResultSrcW <= 2'b00;
        end else begin
            // MXFP4: ket qua MX vao W tu kenh rieng (ResultSrcW = 11 chon MXResultW). Quy tac xung dot dam bao khong co
            // lenh that su ghi GPR o M cung chu ky (lenh o M co the la lenh ghi x0, bi bo di).
            RegWriteW  <= RegWriteM | MXWriteX3;
            ResultSrcW <= MXWriteX3 ? 2'b11 : ResultSrcM;
        end"""),
 ("""    reg IllegalE, ScaleStoreE, ScaleLoadE, ScaleLoadM;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;
        end else if (FlushE) begin
            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;
        end else begin
            MXValidE <= MXLegalD; ScaleWriteE <= ScaleWriteD; ScaleIdxE <= ScaleIdxD; IllegalE <= IllegalD;
            ScaleStoreE <= C1Sts; ScaleLoadE <= C1Lds;
        end
    end""", """    reg IllegalE, ScaleStoreE, ScaleLoadE, ScaleLoadM;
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
    end"""),
])

# ----------------------------------------------------------------------------------------------- Hazard_Unit
patch(R + '/Hazard_Unit.sv', [
 ("""    input [4:0] RdD,
    input UsesRdSrcD,
""", """    input [4:0] RdD,
    input UsesRdSrcD,
    input RegWriteD,                                  // lenh o D (khong phai MX) ghi GPR
    input MXWriteE, MXWriteM, MXWriteX1, MXWriteX2,   // lenh MX ghi GPR o E/M/X1/X2 (rd != x0)
    input [4:0] RdX1, RdX2,
"""),
 ("    wire lwStall, scaleStall;\n", "    wire lwStall, scaleStall, mxStall;\n"),
 ("""    // MXFP4: lenh o E co ResultSrcE[0] = 1 (load hoac ket qua MX) chua co du lieu o dau M, nen them dieu kien rd lam nguon""",
  """    // MXFP4: lenh o E co ResultSrcE[0] = 1 (load) chua co du lieu o dau M, nen them dieu kien rd lam nguon (acc cua MX)"""),
 ("""    assign StallF = lwStall | scaleStall;
    assign StallD = lwStall | scaleStall;

    assign FlushE = lwStall | scaleStall | PCSrcE; //PCJalSrcE;""", """    // MXFP4 (kien truc B): scoreboard dich GPR cua lenh MX. Moi tag chi hop le khi lenh MX ghi GPR va rd != x0.
    //  RAW: lenh o D doc rs1, rs2 hoac rd (acc) trung dich cua lenh MX o E/M/X1/X2. O X3 thi forward tu W, khong stall.
    //  WAW: lenh o D (khong phai MX) ghi cung GPR voi lenh MX o E/M/X1 (neu khong, MX ghi de gia tri cu len ket qua moi).
    //  Xung dot cong ghi: lenh o D (khong phai MX) ghi GPR se toi W cung chu ky voi MX dang o X1, nen bi giu 1 chu ky.
    //  ~PCSrcE: giong scaleStall, stall khong duoc thang flush cua branch.
    wire useRdD = UsesRdSrcD;
    wire rawE  = MXWriteE  & ((RdE  == Rs1D) | (RdE  == Rs2D) | (useRdD & (RdE  == RdD)));
    wire rawM  = MXWriteM  & ((RdM  == Rs1D) | (RdM  == Rs2D) | (useRdD & (RdM  == RdD)));
    wire rawX1 = MXWriteX1 & ((RdX1 == Rs1D) | (RdX1 == Rs2D) | (useRdD & (RdX1 == RdD)));
    wire rawX2 = MXWriteX2 & ((RdX2 == Rs1D) | (RdX2 == Rs2D) | (useRdD & (RdX2 == RdD)));
    wire wawD  = RegWriteD & ((MXWriteE & (RdE == RdD)) | (MXWriteM & (RdM == RdD)) | (MXWriteX1 & (RdX1 == RdD)));
    wire wbConflict = RegWriteD & (RdD != 5'b0) & MXWriteX1;
    assign mxStall = (rawE | rawM | rawX1 | rawX2 | wawD | wbConflict) & ~PCSrcE;

    assign StallF = lwStall | scaleStall | mxStall;
    assign StallD = lwStall | scaleStall | mxStall;

    assign FlushE = lwStall | scaleStall | mxStall | PCSrcE; //PCJalSrcE;"""),
])

# ----------------------------------------------------------------------------------------------- Datapath
patch(R + '/Datapath.sv', [
 ("""    output logic [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdD, RdM, RdE, RdW,
""", """    output logic [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdD, RdM, RdE, RdW,
    output logic [4:0] RdX1, RdX2,                   // MXFP4: rd cua lenh MX o X1, X2 (cho scoreboard)
    input  logic MXWriteX3,                          // MXFP4: lenh MX ghi GPR dang o X3, vao W o chu ky ke
"""),
 ("""	wire [31:0] MXResultM;
	reg  [31:0] MXResultW;""", """	wire [31:0] MXResultX3;
	reg  [31:0] MXResultW;
	reg  [4:0]  RdX3;"""),
 ("""        .result(MXResultM),""", """        .result(MXResultX3),"""),
 ("""    // MXFP4: khoi MX. Stage 1 o tang E (rs1, rs2, acc sau forwarding), stage 2 o tang M (doc scale, ket qua to hop).
    // Thanh ghi E->M nam ben trong khoi; thanh ghi M->W (MXResultW, ScaleDataW) nam o day.""", """    // MXFP4 (kien truc B): khoi MX 5 tang. E nhan rs1, rs2, acc sau forwarding; M doc scale; X1, X2, X3 tinh tiep;
    // result to hop o cuoi X3. Thanh ghi tang nam ben trong khoi; kenh ghi MX vao W (MXResultW) va ScaleDataW nam o day."""),
 ("""            MXResultW <= MXResultM;
            ScaleDataW <= mx_scale_wdata;
        end
    end""", """            MXResultW <= MXResultX3;
            ScaleDataW <= mx_scale_wdata;
        end
    end

    // MXFP4: rd di cung lenh MX qua X1, X2, X3 (RdM la rd o tang M)
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            RdX1 <= 0;
            RdX2 <= 0;
            RdX3 <= 0;
        end else begin
            RdX1 <= RdM;
            RdX2 <= RdX1;
            RdX3 <= RdX2;
        end
    end"""),
 ("""            RdW <= RdM;
            PCPlusW <= PCPlusM;""", """            RdW <= MXWriteX3 ? RdX3 : RdM;        // MXFP4: ket qua MX vao W tu kenh rieng
            PCPlusW <= PCPlusM;"""),
])

# ----------------------------------------------------------------------------------------------- riscv_32i
patch(R + '/riscv_32i.sv', [
 ("""    wire ScaleStoreM, ScaleLoadW;
""", """    wire ScaleStoreM, ScaleLoadW;
    wire RegWriteD, MXWriteE, MXWriteM, MXWriteX1, MXWriteX2, MXWriteX3;
    wire [4:0] RdX1, RdX2;
"""),
 ("""        .ScaleStoreM(ScaleStoreM),
        .ScaleLoadW(ScaleLoadW)
    );

    Hazard_Unit""", """        .ScaleStoreM(ScaleStoreM),
        .ScaleLoadW(ScaleLoadW),
        .RegWriteD(RegWriteD),
        .MXWriteE(MXWriteE),
        .MXWriteM(MXWriteM),
        .MXWriteX1(MXWriteX1),
        .MXWriteX2(MXWriteX2),
        .MXWriteX3(MXWriteX3)
    );

    Hazard_Unit"""),
 ("""        .ForwardCE(ForwardCE)
    );""", """        .ForwardCE(ForwardCE),
        .RegWriteD(RegWriteD),
        .MXWriteE(MXWriteE),
        .MXWriteM(MXWriteM),
        .MXWriteX1(MXWriteX1),
        .MXWriteX2(MXWriteX2),
        .RdX1(RdX1),
        .RdX2(RdX2)
    );"""),
 ("""        .ScaleStoreM(ScaleStoreM),
        .ScaleLoadW(ScaleLoadW)
    );

endmodule""", """        .ScaleStoreM(ScaleStoreM),
        .ScaleLoadW(ScaleLoadW),
        .RdX1(RdX1),
        .RdX2(RdX2),
        .MXWriteX3(MXWriteX3)
    );

endmodule"""),
])
print("phase 6 patch ap dung xong")
