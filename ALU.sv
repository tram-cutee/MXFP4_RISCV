module ALU(
    input [31:0] SrcAEALU, SrcBEALU,
    input [3:0] ALUControlE,
    output ZeroE, SignE, LtE, LtuE,
    output reg [31:0] ALUResultE
);

    wire [31:0] sum;
    wire overflow;

    assign sum = SrcAEALU + (ALUControlE[0] ? ~SrcBEALU : SrcBEALU) + ALUControlE[0];
    assign overflow = ~(ALUControlE[0] ^ SrcBEALU[31] ^ SrcAEALU[31]) & (SrcAEALU[31] ^ sum[31]) & (~ALUControlE[1]);

    assign ZeroE = (ALUResultE == 32'b0) ? 1'b1 : 1'b0;
    assign SignE = ALUResultE[31];
    assign LtE   = ($signed(SrcAEALU) < $signed(SrcBEALU));   // blt, bge
    assign LtuE  = (SrcAEALU < SrcBEALU);                      // bltu, bgeu

    always @(ALUControlE, SrcAEALU, SrcBEALU, sum, overflow) begin
        case(ALUControlE)
            4'b0000: ALUResultE = sum;
				4'b0001: ALUResultE = sum; // sum or diff
				4'b0010: ALUResultE = SrcAEALU & SrcBEALU;	// and
				4'b0011: ALUResultE = SrcAEALU | SrcBEALU;	// or
				4'b0100: ALUResultE = SrcAEALU << SrcBEALU[4:0];	// sll, slli
				4'b0101: ALUResultE = {{31{1'b0}}, overflow ^ sum[31]}; //slt, slti
				4'b0110: ALUResultE = SrcAEALU ^ SrcBEALU;   // Xor
				4'b0111: ALUResultE = SrcAEALU >> SrcBEALU[4:0];  // shift logic
				4'b1000: ALUResultE = ($unsigned(SrcAEALU) < $unsigned(SrcBEALU)); //sltu, stlui
				4'b1111: ALUResultE = $signed(SrcAEALU) >>> SrcBEALU[4:0]; //shift arithmetic
				default: ALUResultE = 32'bx;
        endcase
    end
endmodule