
`timescale 1ns/1ps

module tb_ALU;
//input 
   logic [31:0] SrcAEALU, SrcBEALU;
   logic [3:0] ALUControlE;
//output
   logic ZeroE, SignE;
   logic [31:0] ALUResultE;
	logic [31:0] golden_result;
//local variables
	integer i, j;
	logic [99:0] test_vector [0:24];
	integer pass_count, fail_count;
//local parameter
	localparam _add	= 4'b0000;
	localparam _sub	= 4'b0001;
	localparam _and	= 4'b0010;
	localparam _or 	= 4'b0011;
	localparam _sll	= 4'b0100;
	localparam _slt	= 4'b0101;
	localparam _xor	= 4'b0110;
	localparam _srl	= 4'b0111;
	localparam _sltu	= 4'b1000;
	localparam _sra	= 4'b1111;
//DUT instance
	ALU dut(
		.SrcAEALU(SrcAEALU), 
		.SrcBEALU(SrcBEALU),
		.ALUControlE(ALUControlE),
		.ZeroE(ZeroE), 
		.SignE(SignE),
		.ALUResultE(ALUResultE)
	);
//Load testvecter
	task loading; 
	begin
		$display("==== LOADING TESTVECTORS ====");
		for (j = 0; j < 25; j = j + 1)
		//$readmemb("D:\\Vinh\\RISC_V_Pipeline\\testbench\\ALU\\testvector_ALU.txt",test_vector); 
		$readmemb("F:\\Pipeline_FINAL\\testbench\\ALU\\testvector_ALU.txt",test_vector); 
	end
	endtask
	
	task checking;
	input [31:0] SrcAEALU, SrcBEALU, ALUControlE, ALUResultE, golden_result;
	begin
		case(ALUControlE)
			_add	:	begin
				if(ALUResultE != golden_result) begin		
					$display("ARITHMETIC_OPERATION_FAIL: ALUResultE = %d, expected = %d", $time, $signed(ALUResultE), $signed(golden_result));
					fail_count = fail_count + 1;
				end else begin 
					$display("ARITHMETIC_OPERATION_PASS: %d + %d = %d", $signed(SrcAEALU), $signed(SrcBEALU),$signed(ALUResultE));
					pass_count = pass_count + 1;
				end
			end
			_sub	:	begin
				if(ALUResultE != golden_result) begin
					$display("ARITHMETIC_OPERATION_FAIL: ALUResultE = %d, expected = %d", $time, ALUResultE, golden_result);
					fail_count = fail_count + 1;
				end else begin
					$display("ARITHMETIC_OPERATION_PASS: %d - %d = %d", $signed(SrcAEALU), $signed(ALUResultE), $signed(golden_result));
					pass_count = pass_count + 1;
				end
			end
			_sll	:	begin
				if(ALUResultE != golden_result) begin
					$display("SHIFT_OPERATION_FAIL: ALUResultE = %b, expected = %b", $time, ALUResultE, golden_result);
					fail_count = fail_count + 1;
				end else begin
					$display("SHIFT_OPERATION_PASS: %b << %d = %b", SrcAEALU, SrcBEALU,ALUResultE);
					pass_count = pass_count + 1;
				end
			end
			_slt	:	begin
				if(ALUResultE != golden_result) begin
					$display("COMPARISON_OPERATION_FAIL: ALUResultE = %d, expected = %d", $time, $signed(ALUResultE), $signed(golden_result));
					fail_count = fail_count + 1;
				end else begin
					$display("COMPARISON_OPERATION_PASS: %d < %d = %b",$signed(SrcAEALU), $signed(SrcBEALU),$signed(ALUResultE));
					pass_count = pass_count + 1;
				end
			end
			_xor	:	begin
				if(ALUResultE != golden_result) begin	
					$display("BITWISE_OPERATION_FAIL: ALUResultE = %b, expected = %b", $time, ALUResultE, golden_result);
					fail_count = fail_count + 1;
				end else begin
					$display("BITWISE_OPERATION_PASS: %b ^ %b = %b", SrcAEALU, SrcBEALU,ALUResultE);
					pass_count = pass_count + 1;
				end
			end
			_srl	:	begin
				if(ALUResultE != golden_result) begin		
					$display("SHIFT_OPERATION_FAIL: ALUResultE = %b, expected = %b", $time, ALUResultE, golden_result);
					fail_count = fail_count + 1;
				end else begin
					$display("SHIFT_OPERATION_PASS: %b >> %d = %b", SrcAEALU, SrcBEALU,ALUResultE);
					pass_count = pass_count + 1;
				end
			end
			_sltu	:	begin
				if(ALUResultE != golden_result) begin	
					$display("COMPARISON_OPERATION_FAIL: ALUResultE = %b, expected = %b", $time, $unsigned(ALUResultE), $unsigned(golden_result));
					fail_count = fail_count + 1;
				end else begin
					$display("COMPARISON_OPERATION_PASS: %d < %d = %b", $unsigned(SrcAEALU), $unsigned(SrcBEALU),$unsigned(ALUResultE));
					pass_count = pass_count + 1;
				end
			end
			_sra	:	begin
				if(ALUResultE != golden_result) begin
					$display("SHIFT_OPERATION_FAIL: ALUResultE = %b, expected = %b", $time, ALUResultE, golden_result);
					fail_count = fail_count + 1;
				end else begin
					$display("SHIFT_OPERATION_PASS: %b >>> %d = %b", SrcAEALU, SrcBEALU,ALUResultE);
					pass_count = pass_count + 1;
				end
			end
			_or 	:	begin
				if(ALUResultE != golden_result) begin	
					$display("BITWISE_OPERATION_FAIL: ALUResultE = %b, expected = %b", $time, ALUResultE, golden_result);
					fail_count = fail_count + 1;
				end else begin
					$display("BITWISE_OPERATION_PASS: %b | %b = %b", SrcAEALU, SrcBEALU,ALUResultE);
					pass_count = pass_count + 1;
				end
			end
			_and	:	begin
				if(ALUResultE != golden_result) begin
					$display("BITWISE_OPERATION_FAIL: ALUResultE = %b, expected = %b", $time, ALUResultE, golden_result);
					fail_count = fail_count + 1;
				end else begin
					$display("BITWISE_OPERATION_PASS: %b & %b = %b", SrcAEALU, SrcBEALU,ALUResultE);
					pass_count = pass_count + 1;
				end
			end
			default:
				if(ALUResultE != 32'bx) begin
					$display("RANDOM_TEST_FAIL: ALUResultE = %h", $time, ALUResultE);
					fail_count = fail_count + 1;
				end
			endcase
		end
	endtask
	

	initial begin
		pass_count = 0;
		fail_count = 0;
		loading();
		for(i = 0; i < 100; i = i + 1) begin
			{SrcAEALU, SrcBEALU, ALUControlE,golden_result} = test_vector[i];
			#50;
			checking(SrcAEALU, SrcBEALU, ALUControlE, ALUResultE, golden_result);
		end
		$display("\n==== END CHECKING ====");
		if (fail_count == 0)
			$display("\n ALL TESTS PASSED! (%0d / %0d)", pass_count, pass_count + fail_count);
		else
			$display("\n TEST FAILED! Passed=%0d | Failed=%0d", pass_count, fail_count);
		$stop;
	end
	
	
endmodule
			