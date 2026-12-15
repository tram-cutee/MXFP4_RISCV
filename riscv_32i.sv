module riscv_32i(
    input clk, rst_n,
    input [31:0] instrF, ReadDataM, 
    output [31:0] ALUResultM, WriteDataM, PCF,
    output [3:0] ByteEnM,
    output MemWriteM
);

    wire RegWriteW, RegWriteM, StallF, StallD, FlushD, FlushE;
    wire ZeroE, SignE, LtE, LtuE, ALUSrcAE, PCSrcE, PCJalSrcE;
    wire [1:0] ResultSrcE, ResultSrcW, ALUSrcBE, ForwardAE, ForwardBE;
    wire [2:0] ImmSrcD;
    wire [3:0] ALUControlE;
    wire [4:0] Rs1D, Rs1E, Rs2D, Rs2E, RdD, RdE, RdM, RdW; 
	 wire [31:0]instrD;
    // MXFP4
    wire [1:0] ForwardCE;
    wire MXValidE, UsesRdSrcD, ScaleReadAD, ScaleReadBD, ScaleWriteE, ScaleWriteM, ScaleWriteW;
    wire ScaleStoreM, ScaleLoadW;
    wire RegWriteD, MXWriteE, MXWriteM, MXWriteX1, MXWriteX2, MXWriteX3;
    wire [4:0] RdX1, RdX2;
    wire [2:0] ScaleIdxAD, ScaleIdxBD, ScaleIdxE, ScaleIdxM, ScaleIdxW;

    Control_Unit control_unit (
        .clk(clk),
		  .rst_n(rst_n),
        .Op(instrD[6:0]),
        .funct3(instrD[14:12]),
        .funct7(instrD[31:25]),
        .Rs2field(instrD[24:20]),
        .Rdfield(instrD[11:7]),
        .funct7b5(instrD[30]),
        .ZeroE(ZeroE),
        .SignE(SignE),
        .LtE(LtE),
        .LtuE(LtuE),
        .FlushE(FlushE),
        .RegWriteM(RegWriteM),
        .RegWriteW(RegWriteW),
        .ResultSrcW(ResultSrcW),
        .ResultSrcE(ResultSrcE),
        .MemWriteM(MemWriteM),
        .ALUControlE(ALUControlE),
        .ALUSrcAE(ALUSrcAE),
        .ALUSrcBE(ALUSrcBE),
        .PCJalSrcE(PCJalSrcE),
        .ImmSrcD(ImmSrcD),
        .PCSrcE(PCSrcE),
        .MXValidE(MXValidE),
        .UsesRdSrcD(UsesRdSrcD),
        .ScaleReadAD(ScaleReadAD),
        .ScaleReadBD(ScaleReadBD),
        .ScaleWriteE(ScaleWriteE),
        .ScaleWriteM(ScaleWriteM),
        .ScaleWriteW(ScaleWriteW),
        .ScaleIdxAD(ScaleIdxAD),
        .ScaleIdxBD(ScaleIdxBD),
        .ScaleIdxE(ScaleIdxE),
        .ScaleIdxM(ScaleIdxM),
        .ScaleIdxW(ScaleIdxW),
        .ScaleStoreM(ScaleStoreM),
        .ScaleLoadW(ScaleLoadW),
        .RegWriteD(RegWriteD),
        .MXWriteE(MXWriteE),
        .MXWriteM(MXWriteM),
        .MXWriteX1(MXWriteX1),
        .MXWriteX2(MXWriteX2),
        .MXWriteX3(MXWriteX3)
    );

    Hazard_Unit hazard_unit (
        .StallD(StallD),
        .StallF(StallF),
        .FlushD(FlushD),
        .FlushE(FlushE),
        .ForwardAE(ForwardAE),
        .ForwardBE(ForwardBE),
        .RegWriteM(RegWriteM),
        .RegWriteW(RegWriteW),
        .ResultSrcE(ResultSrcE),
        .RdW(RdW),
        .RdM(RdM),
        .PCSrcE(PCSrcE),
        .Rs1E(Rs1E),
        .Rs1D(Rs1D),
        .Rs2D(Rs2D),
        .Rs2E(Rs2E),
        .RdE(RdE),
        .RdD(RdD),
        .UsesRdSrcD(UsesRdSrcD),
        .ScaleReadAD(ScaleReadAD),
        .ScaleReadBD(ScaleReadBD),
        .ScaleWriteE(ScaleWriteE),
        .ScaleWriteM(ScaleWriteM),
        .ScaleWriteW(ScaleWriteW),
        .ScaleIdxAD(ScaleIdxAD),
        .ScaleIdxBD(ScaleIdxBD),
        .ScaleIdxE(ScaleIdxE),
        .ScaleIdxM(ScaleIdxM),
        .ScaleIdxW(ScaleIdxW),
        .ForwardCE(ForwardCE),
        .RegWriteD(RegWriteD),
        .MXWriteE(MXWriteE),
        .MXWriteM(MXWriteM),
        .MXWriteX1(MXWriteX1),
        .MXWriteX2(MXWriteX2),
        .RdX1(RdX1),
        .RdX2(RdX2)
    );

    Datapath datapath (
        .clk(clk),
        .rst_n(rst_n),
        .instrD(instrD),
        .ResultSrcW(ResultSrcW),
        .PCJalSrcE(PCJalSrcE),
        .PCSrcE(PCSrcE),
        .ALUSrcAE(ALUSrcAE),
        .ALUSrcBE(ALUSrcBE),
        .RegWriteW(RegWriteW),
        .ImmSrcD(ImmSrcD),
        .ALUControlE(ALUControlE),
        .ZeroE(ZeroE),
        .SignE(SignE),
        .LtE(LtE),
        .LtuE(LtuE),
        .ByteEnM(ByteEnM),
        .PCF(PCF),
        .instrF(instrF),
        .ALUResultM(ALUResultM),
        .WriteDataM(WriteDataM),
        .ReadDataM(ReadDataM),
        .ForwardAE(ForwardAE),
        .ForwardBE(ForwardBE),
        .Rs1E(Rs1E),
        .Rs1D(Rs1D),
        .Rs2D(Rs2D),
        .Rs2E(Rs2E),
        .RdE(RdE),
        .RdM(RdM),
        .RdW(RdW),
        .StallD(StallD),
        .StallF(StallF),
        .FlushD(FlushD),
        .FlushE(FlushE),
        .RdD(RdD),
        .ForwardCE(ForwardCE),
        .MXValidE(MXValidE),
        .ScaleWriteW(ScaleWriteW),
        .ScaleIdxM(ScaleIdxM),
        .ScaleIdxW(ScaleIdxW),
        .ScaleStoreM(ScaleStoreM),
        .ScaleLoadW(ScaleLoadW),
        .RdX1(RdX1),
        .RdX2(RdX2),
        .MXWriteX3(MXWriteX3)
    );

endmodule