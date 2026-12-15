module Datapath (
    input clk, rst_n,
    input logic RegWriteW, PCSrcE, ALUSrcAE,
    input logic StallD, StallF, FlushD, FlushE,PCJalSrcE,
    input logic [1:0] ResultSrcW, ALUSrcBE, ForwardAE, ForwardBE,
    input logic [1:0] ForwardCE,                    // MXFP4
    input logic MXValidE, ScaleWriteW,               // MXFP4
    input logic [2:0] ScaleIdxM, ScaleIdxW,          // MXFP4
    input logic ScaleStoreM, ScaleLoadW,              // MXFP4: mx.sts o M, mx.lds o W
    input logic [2:0] ImmSrcD, 
    input logic [3:0] ALUControlE,
    input logic [31:0] ReadDataM, instrF,
    output logic ZeroE, SignE, LtE, LtuE,
    output logic [3:0] ByteEnM,
    output logic [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdD, RdM, RdE, RdW,
    output logic [4:0] RdX1, RdX2,                   // MXFP4: rd cua lenh MX o X1, X2 (cho scoreboard)
    input  logic MXWriteX3,                          // MXFP4: lenh MX ghi GPR dang o X3, vao W o chu ky ke
    output logic [31:0] PCF, instrD, ALUResultM, WriteDataM
);

	reg [31:0] PCD, PCE;
	reg [31:0] ALUResultW, ReadDataW, WriteDataE, ResultW;
	reg [31:0] PCPlusD, PCPlusE, PCPlusM, PCPlusW;
	reg [31:0] ImmExtD, ImmExtE;
	reg [31:0] RD1D, RD2D, RD1E, RD2E;
	// MXFP4: RdD da chuyen thanh cong ra (Hazard_Unit dung de phat hien rd la toan hang nguon)
	reg [2:0]  funct3E, funct3M;      // funct3 di theo lenh (dung cho load/store byte, half)
	reg [31:0] WriteDataRawM;
	reg [31:0] LoadDataM;
	
	wire [31:0] PCNextF, PCPlusF;	
	wire [31:0] PCTargetE, BranJumpTarget;
	wire [31:0] SrcAE, SrcBEALU, SrcAEALU;
	wire [31:0] ALUResultE;

	// MXFP4
	wire [31:0] RD3D;
	reg  [31:0] RD3E;
	reg  [6:0]  funct7E;
	wire [31:0] SrcCE;
	wire [31:0] MXResultX3;
	reg  [31:0] MXResultW;
	reg  [4:0]  RdX3;
	wire [2:0]  scale_ridx_a, scale_ridx_b, mx_scale_widx;
	wire [7:0]  scale_a, scale_b, mx_scale_wdata;
	wire        mx_scale_we;
	reg  [7:0]  ScaleDataW;
	wire [7:0]  scale_s;
	wire [31:0] WriteDataSelM;

    //Fetch
    assign BranJumpTarget = (PCJalSrcE) ? {ALUResultE[31:1], 1'b0} : PCTargetE;   // jalr: xoa bit 0
    assign PCNextF = (PCSrcE) ? BranJumpTarget : PCPlusF;

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            PCF <= 0;
        end else if (!StallF) begin
            PCF <= PCNextF;
        end
    end

    assign PCPlusF = $signed(32'd4) + $signed(PCF);

    //IF_ID
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            PCD <= 0;
            instrD <= 0;
            PCPlusD <= 0;
        end else if (!StallD) begin
            if(FlushD) begin
                PCD <= 0;
                instrD <= 0;
                PCPlusD <= 0;
            end else begin
                PCD <= PCF;
                instrD <= instrF;
                PCPlusD <= PCPlusF;
            end
        end
    end

    assign Rs1D = instrD[19:15];
    assign Rs2D = instrD[24:20];

    regfile regfile(
        .clk(clk),
        .a1(Rs1D),
        .a2(Rs2D),
        .a3(RdW),
        .we3(RegWriteW),
        .wd3(ResultW),
        .rd1(RD1D),
        .rd2(RD2D),
        .a4(RdD),              // MXFP4
        .rd4(RD3D)
    );

    assign RdD = instrD[11:7];

    always @(instrD, ImmSrcD) begin
        case(ImmSrcD)
		3'b000: ImmExtD = {{20{instrD[31]}}, instrD[31:20]};	//I	
		3'b001: ImmExtD = {{20{instrD[31]}}, instrD[31:25], instrD[11:7]};	//S	
		3'b010: ImmExtD = {{20{instrD[31]}}, instrD[7], instrD[30:25], instrD[11:8], 1'b0};	//B
		3'b011: ImmExtD = {{12{instrD[31]}}, instrD[19:12], instrD[20], instrD[30:21], 1'b0};	//J	
		3'b100: ImmExtD = {instrD[31:12], 12'b0};		//U
		default: ImmExtD = 32'bx; 
        endcase
    end

    //ID_IE
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            RD1E <= 0;
            RD2E <= 0;
            PCE <= 0;
            Rs1E <= 0;
            Rs2E <= 0;
            RdE <= 0;
            ImmExtE <= 0;
            PCPlusE <= 0;
            funct3E <= 0;
        end else if (FlushE) begin
            RD1E <= 0;
            RD2E <= 0;
            PCE <= 0;
            Rs1E <= 0;
            Rs2E <= 0;
            RdE <= 0;
            ImmExtE <= 0;
            PCPlusE <= 0;
            funct3E <= 0;
        end else begin
            RD1E <= RD1D;
            RD2E <= RD2D;
            PCE <= PCD;
            Rs1E <= Rs1D;
            Rs2E <= Rs2D;
            RdE <= RdD;
            ImmExtE <= ImmExtD;
            PCPlusE <= PCPlusD;
            funct3E <= instrD[14:12];
        end
    end

    // MXFP4: thanh ghi ID/EX cho toan hang acc (rd) va funct7; flush cung dieu kien voi cac thanh ghi ID/EX khac
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            RD3E <= 0;
            funct7E <= 0;
        end else if (FlushE) begin
            RD3E <= 0;
            funct7E <= 0;
        end else begin
            RD3E <= RD3D;
            funct7E <= instrD[31:25];
        end
    end

    assign SrcCE = (ForwardCE == 2'b00) ? RD3E :
                   (ForwardCE == 2'b01) ? ResultW :
                   (ForwardCE == 2'b10) ? ALUResultM : 32'bx;

    assign SrcAE = (ForwardAE == 2'b00) ? RD1E :
                    (ForwardAE == 2'b01) ? ResultW :
                    (ForwardAE == 2'b10) ? ALUResultM : 2'bxx;

    assign WriteDataE = (ForwardBE == 2'b00) ? RD2E :
                    (ForwardBE == 2'b01) ? ResultW :
                    (ForwardBE == 2'b10) ? ALUResultM : 2'bxx;  

    assign SrcAEALU = (ALUSrcAE) ? 32'b0 : SrcAE;
    assign SrcBEALU = (ALUSrcBE == 2'b00) ? WriteDataE :
                      (ALUSrcBE == 2'b01) ? ImmExtE :
                      (ALUSrcBE == 2'b10) ? PCTargetE : 2'bxx; 
    
    assign PCTargetE = $signed(ImmExtE) + $signed(PCE);

    ALU alu (
        .SrcAEALU(SrcAEALU),
        .SrcBEALU(SrcBEALU),
        .ALUControlE(ALUControlE),
        .ALUResultE(ALUResultE),
        .ZeroE(ZeroE),
        .SignE(SignE),
        .LtE(LtE),
        .LtuE(LtuE)
    );

    //IE_IM
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            ALUResultM <= 0;
            WriteDataRawM <= 0;
            RdM <= 0;
            PCPlusM <= 0;
            funct3M <= 0;
        end else begin
            ALUResultM <= ALUResultE;
            WriteDataRawM <= WriteDataE;
            funct3M <= funct3E;
            RdM <= RdE;
            PCPlusM <= PCPlusE;
        end
    end    

    // MXFP4: mx.sts ghi byte scale doc o tang M (khong dung rs2, vi rs2 chi la chi so scale)
    assign WriteDataSelM = ScaleStoreM ? {24'b0, scale_s} : WriteDataRawM;

    //Store: can chinh du lieu ghi va byte enable theo funct3 (sb, sh, sw)
    always @(*) begin
        case (funct3M[1:0])
            2'b00:   WriteDataM = {4{WriteDataSelM[7:0]}};
            2'b01:   WriteDataM = {2{WriteDataSelM[15:0]}};
            default: WriteDataM = WriteDataSelM;
        endcase
        case (funct3M[1:0])
            2'b00:   ByteEnM = 4'b0001 << ALUResultM[1:0];
            2'b01:   ByteEnM = ALUResultM[1] ? 4'b1100 : 4'b0011;
            default: ByteEnM = 4'b1111;
        endcase
    end

    //Load: chon byte/half tu word doc ra, mo rong dau (lb, lh) hoac mo rong 0 (lbu, lhu)
    wire [31:0] ReadShiftM = ReadDataM >> {ALUResultM[1:0], 3'b000};
    always @(*) begin
        case (funct3M)
            3'b000:  LoadDataM = {{24{ReadShiftM[7]}},  ReadShiftM[7:0]};    // lb
            3'b001:  LoadDataM = {{16{ReadShiftM[15]}}, ReadShiftM[15:0]};   // lh
            3'b100:  LoadDataM = {24'b0, ReadShiftM[7:0]};                   // lbu
            3'b101:  LoadDataM = {16'b0, ReadShiftM[15:0]};                  // lhu
            default: LoadDataM = ReadDataM;                                  // lw
        endcase
    end

    // MXFP4 (kien truc B): khoi MX 5 tang. E nhan rs1, rs2, acc sau forwarding; M doc scale; X1, X2, X3 tinh tiep;
    // result to hop o cuoi X3. Thanh ghi tang nam ben trong khoi; kenh ghi MX vao W (MXResultW) va ScaleDataW nam o day.
    mxfp4_unit mx_unit (
        .clk(clk), .rst_n(rst_n),
        .valid(MXValidE), .funct3(funct3E), .funct7(funct7E),
        .rs1(SrcAE), .rs2(WriteDataE), .acc(SrcCE),
        .scale_a(scale_a), .scale_b(scale_b),
        .scale_ridx_a(scale_ridx_a), .scale_ridx_b(scale_ridx_b),
        .result(MXResultX3),
        .scale_we(mx_scale_we), .scale_widx(mx_scale_widx), .scale_wdata(mx_scale_wdata)
    );

    scale_regfile scale_rf (
        .clk(clk), .rst_n(rst_n),
        // mx.lds ghi byte vua doc tu bo nho (ReadDataW[7:0], nhanh lbu da zero-extend); sscale/sset/... ghi byte tu khoi MX
        .we(ScaleWriteW), .widx(ScaleIdxW), .wdata(ScaleLoadW ? ReadDataW[7:0] : ScaleDataW),
        .ridx_a(scale_ridx_a), .ridx_b(scale_ridx_b),
        .rdata_a(scale_a), .rdata_b(scale_b),
        .ridx_s(ScaleIdxM), .rdata_s(scale_s)
    );

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            MXResultW <= 0;
            ScaleDataW <= 0;
        end else begin
            MXResultW <= MXResultX3;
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
    end

    //IE_IW
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            ALUResultW <= 0;
            ReadDataW <= 0;
            RdW <= 0;
            PCPlusW <= 0;
        end else begin
            ALUResultW <= ALUResultM;
            ReadDataW <= LoadDataM;
            RdW <= MXWriteX3 ? RdX3 : RdM;        // MXFP4: ket qua MX vao W tu kenh rieng
            PCPlusW <= PCPlusM;
        end
    end

    assign ResultW = (ResultSrcW == 2'b00) ? ALUResultW :
                     (ResultSrcW == 2'b01) ? ReadDataW :
                     (ResultSrcW == 2'b10) ? PCPlusW :
                     (ResultSrcW == 2'b11) ? MXResultW : 2'bxx;      
    
endmodule