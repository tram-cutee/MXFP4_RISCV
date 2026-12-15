`timescale 1ns/1ps

module tb_top_final;

    // =======================
    // Parameters
    // =======================
    parameter CLK_PERIOD = 10;    // 100 MHz
    parameter ISA        = 10;    // Number of ISAs

    // =======================
    // DUT connections
    // =======================
    reg clk;
    reg rst_n;

    // DUT instance
    top dut (
        .clk(clk),
        .rst_n(rst_n),
        .DataAdrM(), 
        .WriteDataM(),
        .MemWriteM()
    );

    // =======================
    // Clock generation
    // =======================
    initial begin
        clk = 1'b1;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

    // =======================
    // Task to load test vectors for an ISA
    // =======================
    task load_test_vectors;
			integer k;
			for (k = 0; k < ISA; k = k + 1) begin
            case(k)
            0: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_add_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_add_golden.txt", golden_reg[k]);
            end
            1: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sub_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sub_golden.txt", golden_reg[k]);
            end
            2: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sll_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sll_golden.txt", golden_reg[k]);
            end
            3: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slt_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slt_golden.txt", golden_reg[k]);
            end
            4: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sltu_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sltu_golden.txt", golden_reg[k]);
            end
            5: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_xor_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_xor_golden.txt", golden_reg[k]);
            end
            6: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srl_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srl_golden.txt", golden_reg[k]);
            end
				7: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sra_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sra_golden.txt", golden_reg[k]);
            end
            8: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_or_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_or_golden.txt", golden_reg[k]);
            end
            9: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_and_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_and_golden.txt", golden_reg[k]);
            end
				endcase
			end
    endtask
	 
		task display_isa;
			input integer isa;
            case(isa)
            0: $display("\n==== Loading add ====");
            1: $display("\n==== Loading sub ====");
            2: $display("\n==== Loading sll ====");
            3: $display("\n==== Loading slt ====");
            4: $display("\n==== Loading sltu ====");
            5: $display("\n==== Loading xor ====");
            6: $display("\n==== Loading srl ====");
            7: $display("\n==== Loading sra ====");
            8: $display("\n==== Loading or ====");
            9: $display("\n==== Loading and ====");
			endcase
    endtask

    // =======================
    // Main testbench loop
    // =======================
    logic [31:0] ins [0:ISA-1];
    logic [31:0] golden_reg [0:ISA-1][0:31];
	 logic [31:0] test_reg [0:ISA-1][0:31];
    integer i, j;
	 integer pass_count, fail_count;

    initial begin
			// Load test vectors 
			$readmemb("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_ins.txt",ins);
			load_test_vectors();			
			for (j = 0; j < ISA; j = j + 1) begin
				
				rst_n = 1'b0;
				#(CLK_PERIOD);
				rst_n = 1'b1;
				
				// Load test vectors into regfile, IMEM
				display_isa(j);
            dut.imem.RAM[0] = ins[j];
				dut.rv.datapath.regfile.rf = test_reg[j];
            // Wait for pipeline to finish
				pass_count = 0;
				fail_count = 0;
            #100;
				
						
            // Check all registers
            for (i = 0; i < 32; i = i + 1) begin
					if (dut.rv.datapath.regfile.rf[i] === golden_reg[j][i]) begin
						pass_count = pass_count + 1;
					end else begin
						fail_count = fail_count + 1;
						$display("Mismatch: x%0d => DUT=0x%08h | GOLDEN=0x%08h", i, dut.rv.datapath.regfile.rf[i], golden_reg[j][i]);
					end
            end
				if (fail_count == 0)
						$display("ALL TESTS PASSED! (%0d / %0d)", pass_count, 32);
				else
						$display("TEST FAILED! Passed=%0d | Failed=%0d", pass_count, fail_count);
        end
        $stop;
    end
	 
endmodule