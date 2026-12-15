module Hazard_Unit (
    input [4:0] Rs1D, Rs2D, Rs1E, Rs2E,
    input [4:0] RdM, RdW, RdE,
    input RegWriteW, RegWriteM, PCSrcE, //PCJalSrcE;
    input [1:0] ResultSrcE,
    // MXFP4
    input [4:0] RdD,
    input UsesRdSrcD,
    input RegWriteD,                                  // lenh o D (khong phai MX) ghi GPR
    input MXWriteE, MXWriteM, MXWriteX1, MXWriteX2,   // lenh MX ghi GPR o E/M/X1/X2 (rd != x0)
    input [4:0] RdX1, RdX2,
    input ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW,
    input [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW,
    output reg [1:0] ForwardAE, ForwardBE, ForwardCE,
    output StallD, StallF, FlushD, FlushE
); 

    wire lwStall, scaleStall, mxStall;

    always @(Rs1E, Rs2E, RdM, RdW, RegWriteM, RegWriteW) begin
        ForwardAE = 2'b00;
        ForwardBE = 2'b00;

        if ((Rs1E == RdM) & (RegWriteM) & (Rs1E != 0)) begin
            ForwardAE = 2'b10;
        end 
        else if ((Rs1E == RdW) & (RegWriteW) & (Rs1E != 0)) begin
            ForwardAE = 2'b01;
        end

        if ((Rs2E == RdM) & (RegWriteM) & (Rs2E != 0)) begin
            ForwardBE = 2'b10;
        end 
        else if ((Rs2E == RdW) &(RegWriteW) & (Rs2E != 0)) begin
            ForwardBE = 2'b01;
        end
    end

    // MXFP4: ForwardCE chon toan hang acc (rd) cua mx.dot/mx.cvt.mx/mx.amax; rd cua lenh o E chinh la chi so nguon
    always @(*) begin
        ForwardCE = 2'b00;
        if ((RdE == RdM) & RegWriteM & (RdE != 0))      ForwardCE = 2'b10;
        else if ((RdE == RdW) & RegWriteW & (RdE != 0)) ForwardCE = 2'b01;
    end

    // MXFP4: lenh o E co ResultSrcE[0] = 1 (load) chua co du lieu o dau M, nen them dieu kien rd lam nguon (acc cua MX)
    assign lwStall = (ResultSrcE[0] == 1) & ((RdE == Rs1D) | (RdE == Rs2D) | (UsesRdSrcD & (RdE == RdD) & (RdE != 0)));

    // MXFP4: scoreboard scale, stall khi lenh o D doc thanh ghi scale (cung chi so) ma lenh ghi o E/M/W chua xong.
    // ~PCSrcE: khi branch/jump o E dang taken thi stall se thang flush va lam mat nhanh, nen khong stall.
    wire hitE = ScaleWriteE & ((ScaleIdxE == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxE == ScaleIdxBD)));
    wire hitM = ScaleWriteM & ((ScaleIdxM == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxM == ScaleIdxBD)));
    wire hitW = ScaleWriteW & ((ScaleIdxW == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxW == ScaleIdxBD)));
    assign scaleStall = ScaleReadAD & (hitE | hitM | hitW) & ~PCSrcE;

    // MXFP4 (kien truc B): scoreboard dich GPR cua lenh MX. Moi tag chi hop le khi lenh MX ghi GPR va rd != x0.
    //  RAW: lenh o D doc rs1, rs2 hoac rd (acc) trung dich cua lenh MX o E/M/X1/X2. O X3 thi forward tu W, khong stall.
    //  WAW: lenh o D (khong phai MX) ghi cung GPR voi lenh MX o E/M/X1 (neu khong, MX ghi de gia tri cu len ket qua moi); X1 do wbConflict lo.
    //  Xung dot cong ghi: lenh o D (khong phai MX) ghi GPR se toi W cung chu ky voi MX dang o X1, nen bi giu 1 chu ky.
    //  ~PCSrcE: giong scaleStall, stall khong duoc thang flush cua branch.
    wire useRdD = UsesRdSrcD;
    wire rawE  = MXWriteE  & ((RdE  == Rs1D) | (RdE  == Rs2D) | (useRdD & (RdE  == RdD)));
    wire rawM  = MXWriteM  & ((RdM  == Rs1D) | (RdM  == Rs2D) | (useRdD & (RdM  == RdD)));
    wire rawX1 = MXWriteX1 & ((RdX1 == Rs1D) | (RdX1 == Rs2D) | (useRdD & (RdX1 == RdD)));
    wire rawX2 = MXWriteX2 & ((RdX2 == Rs1D) | (RdX2 == Rs2D) | (useRdD & (RdX2 == RdD)));
    // WAW tang X1 da nam trong wbConflict (moi lenh ghi GPR o D bi giu 1 chu ky khi MX o X1), nen wawD chi can E va M.
    wire wawD  = RegWriteD & ((MXWriteE & (RdE == RdD)) | (MXWriteM & (RdM == RdD)));
    wire wbConflict = RegWriteD & (RdD != 5'b0) & MXWriteX1;
    assign mxStall = (rawE | rawM | rawX1 | rawX2 | wawD | wbConflict) & ~PCSrcE;

    assign StallF = lwStall | scaleStall | mxStall;
    assign StallD = lwStall | scaleStall | mxStall;

    assign FlushE = lwStall | scaleStall | mxStall | PCSrcE; //PCJalSrcE;
    assign FlushD = PCSrcE; //PCJalSrcE;

endmodule