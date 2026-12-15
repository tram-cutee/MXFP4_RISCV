
`timescale 1ns/100fs

module tb_regfile;
//input
	logic clk, we3;
	logic [4:0] a1, a2, a3;
	logic [31:0] wd3;

//output
	logic [31:0] rd1, rd2; 

	logic [31:0] i;
	logic [47:0] test_vector [2000:0];

	regfile dut(
		.clk(clk),
		.we3(we3),
		.a1(a1),
		.a2(a2),
		.a3(a3),
		.a4(5'd0),      // MXFP4: cong doc thu 3 khong dung o test nay
		.wd3(wd3),
		.rd1(rd1),
		.rd2(rd2),
		.rd4()
	);
	always begin //khởi tạo clk
	// CLOCK CYCLE = 10
		#5; clk <= 0;
		#5; clk <= 1;
	end
	
	initial begin
//		$readmemb("D:\\Vinh\\RISC_V_Pipeline\\testbench\\regfile\\testvector_regfile.txt",test_vector); 
		$readmemb("F:\\Pipeline_FINAL\\testbench\\regfile\\testvector_regfile.txt",test_vector); 
		i = 32'd0;
		#10000 $stop;
	end

	always @(posedge clk) begin 
		{a1,a2,a3,we3,wd3} = test_vector[i]; #10;
	end
	always @(negedge clk) begin
		i = i + 1;
	end
/*
	always @(negedge clk) begin
		if (rd1 != dut.rf[a1]) 
			$display("time = %d: rd1 = %h, rd[%d] = %h \nError: rd1 READ_OPERATION_TEST FAIL ", $time, rd1, a1, dut.rf[a1]);
		if (rd2 != dut.rf[a2])
			$display("time = %d: rd2 = %h, rd[%d] = %h \nError: rd2 READ_OPERATION_TEST FAIL ", $time, rd2, a2, dut.rf[a2]);
		i = i + 1;
	end
	
	always @(posedge clk) begin	
		if (we3 == 1'b1 && (dut.rf[a3] != wd3) && a3 != 0)
			$display("time = %d: we3 = %b, rf[%d] = %h, wd3 = %h\nError: WRITE_OPERATION_TEST FAILED", $time, we3, a3, dut.rf[a3], wd3);
		if (dut.rf[0] !== 32'b0) 
			$display("time = %d: rf[0] = %h \nError: WRITE_ZERO_REGISTER_WRITE_TEST FAIL ", $time, dut.rf[0]);
		if ((a1 == 0 && rd1 !== 0) || (a2 == 0 && rd2 !== 0))
			$display("time = %d: rf[0] = %h \nError: WRITE_ZERO_REGISTER_READ_TEST FAIL ", $time, dut.rf[0]);
	end
*/
endmodule
	
