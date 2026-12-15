`timescale 1ns/1ps

module tb_instruction;

    // =======================
    // Parameters
    // =======================
    parameter CLK_PERIOD = 10;    // 100 MHz
    parameter ISA        = 29;    // Number of ISAs
	 
    // =======================
    // DUT connections
    // =======================
    reg clk = 0;
    reg rst_n = 0;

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
	 always begin
			#(CLK_PERIOD/2) clk = 1;
			#(CLK_PERIOD/2) clk = 0;
	 end

    // =======================
    // Test vector storage
    // =======================
    // Instruction word per isa
    logic [31:0] ins        [0:ISA-1][0:31];
    // Register file snapshots, flattened as isa
    logic [31:0] test_reg   [0:ISA-1][0:31];
    logic [31:0] golden_reg [0:ISA-1][0:31];
    // Data memory snapshots for lw (index 0) / sw (index 1)
    logic [31:0] test_dmem   [0:1][0:31];
    logic [31:0] golden_dmem [0:1][0:31];

    integer i, j, r;

    // Overall counters
    integer isas_passed;
    integer total_tests_passed, total_tests_failed;

    // ISA metadata
    string isa_names [0:ISA-1];
    string isa_category [0:ISA-1];
    string prev_category;

    // =======================
    // Task to load test vectors for an ISA
    // =======================
	 task automatic load_test_vectors(input integer k, input string name);
		  $readmemb({"D:\\Pipeline_FINAL\\testbench\\Processor\\", name, "\\testvector_regfile_test.txt"},   test_reg[k]);
		  $readmemb({"D:\\Pipeline_FINAL\\testbench\\Processor\\", name, "\\testvector_regfile_golden.txt"}, golden_reg[k]);
		  $readmemh({"D:\\Pipeline_FINAL\\testbench\\Processor\\", name, "\\testvector_ins.txt"},            ins[k]);
	 endtask

    // =======================
    // Task to load a single sub-test's regfile snapshot into the DUT
    // =======================
	task automatic load_regfile_test(input integer isa);
		for (r = 0; r < 32; r = r + 1)
		dut.rv.datapath.regfile.rf[r] = test_reg[isa][r];
	endtask
	 
	task automatic load_dmem(input integer idx);
		for (r = 0; r < 32; r = r + 1)
		dut.dmem.RAM[r] = test_dmem[idx][r];
	endtask

    // =======================
    // Task to check one sub-test's resulting regfile against golden
    // Returns 1 if all 32 registers match, 0 otherwise. Prints mismatches.
    // =======================
	function automatic bit check_regfile(input integer isa);
		bit ok;
      ok = 1;
      for (r = 0; r < 32; r = r + 1) begin
			if (dut.rv.datapath.regfile.rf[r] !== golden_reg[isa][r]) begin
				ok = 0;
            $display("REG Mismatch: x%0d => DUT=0x%08h | GOLDEN=0x%08h",
							r, dut.rv.datapath.regfile.rf[r], golden_reg[isa][r]);
			end
      end
		return ok;
	endfunction
	
	function automatic bit check_dmem(input integer idx);
		bit ok;
		ok = 1;
		for (r = 0; r < 32; r = r + 1) begin
			if (dut.dmem.RAM[r] !== golden_dmem[idx][r]) begin
				ok = 0;
				$display("DRAM Mismatch: x%0d => DUT=0x%08h | GOLDEN=0x%08h",
                     r, dut.dmem.RAM[r], golden_dmem[idx][r]);
        end
		end
		return ok;
	endfunction

    // =======================
    // Main testbench loop
    // =======================
    initial begin
        // ---- ISA name / category table (order matches original ISA index scheme) ----
        isa_names[0]  = "lw";     isa_category[0]  = "I-type";
        isa_names[1]  = "addi";   isa_category[1]  = "I-type";
        isa_names[2]  = "slli";   isa_category[2]  = "I-type";
        isa_names[3]  = "slti";   isa_category[3]  = "I-type";
        isa_names[4]  = "sltiu";  isa_category[4]  = "I-type";
        isa_names[5]  = "xori";   isa_category[5]  = "I-type";
        isa_names[6]  = "srli";   isa_category[6]  = "I-type";
        isa_names[7]  = "srai";   isa_category[7]  = "I-type";
        isa_names[8]  = "ori";    isa_category[8]  = "I-type";
        isa_names[9]  = "andi";   isa_category[9]  = "I-type";
        isa_names[10] = "sw";     isa_category[10] = "S-type";
        isa_names[11] = "add";    isa_category[11] = "R-type";
        isa_names[12] = "sub";    isa_category[12] = "R-type";
        isa_names[13] = "sll";    isa_category[13] = "R-type";
        isa_names[14] = "slt";    isa_category[14] = "R-type";
        isa_names[15] = "sltu";   isa_category[15] = "R-type";
        isa_names[16] = "xor";    isa_category[16] = "R-type";
        isa_names[17] = "srl";    isa_category[17] = "R-type";
        isa_names[18] = "sra";    isa_category[18] = "R-type";
        isa_names[19] = "or";     isa_category[19] = "R-type";
        isa_names[20] = "and";    isa_category[20] = "R-type";
        isa_names[21] = "auipc";  isa_category[21] = "U-type";
        isa_names[22] = "lui";    isa_category[22] = "U-type";
        isa_names[23] = "beq";    isa_category[23] = "B-type";
        isa_names[24] = "bne";    isa_category[24] = "B-type";
        isa_names[25] = "blt";    isa_category[25] = "B-type";
        isa_names[26] = "bge";    isa_category[26] = "B-type";
        isa_names[27] = "jalr";   isa_category[27] = "I-type";
        isa_names[28] = "jal";    isa_category[28] = "J-type";

        // ---- Load all test vectors ----
			for (j = 0; j < ISA; j = j + 1)
				load_test_vectors(j, isa_names[j]);
			
			$readmemb("D:\\Pipeline_FINAL\\testbench\\Processor\\lw\\testvector_dmem_golden.txt", golden_dmem[0]);
			$readmemb("D:\\Pipeline_FINAL\\testbench\\Processor\\sw\\testvector_dmem_golden.txt", golden_dmem[1]);
			$readmemb("D:\\Pipeline_FINAL\\testbench\\Processor\\lw\\testvector_dmem_test.txt",   test_dmem[0]);
			$readmemb("D:\\Pipeline_FINAL\\testbench\\Processor\\sw\\testvector_dmem_test.txt",   test_dmem[1]);

			prev_category      = "";
			isas_passed        = 0;

			for (j = 0; j < ISA; j = j + 1) begin
				bit pass;
					
            // Print a category header whenever the instruction type changes
            if (isa_category[j] != prev_category) begin
                $display("\n===== %s instruction tests =====", isa_category[j]);
                prev_category = isa_category[j];
            end

				 // Load instruction memory and register file
				for (i = 0; i < 32; i = i + 1)
					dut.imem.RAM[i] = ins[j][i];
					
				load_regfile_test(j);
				
				if (j == 0)
					load_dmem(0);
				else if (j == 10)
					load_dmem(1);
				
				rst_n = 1'b0;
				#(CLK_PERIOD);
				rst_n = 1'b1;
				 // Wait for pipeline to finish
				 #10000;
				
				if (j == 0) begin
					 // lw
					 pass = check_regfile(j);
				end
				else if (j == 10) begin
					 // sw
					 pass = check_dmem(1);
				end
				else begin
					 // All other instructions
					 pass = check_regfile(j);
				end
				
				if (pass) begin isas_passed++; 
					$display("%s PASSED", isa_names[j]); 
				end else begin 
					$display("%s FAILED", isa_names[j]); 
				end
        end

        $display("\noverall : %0d/%0d ISA tests passed", isas_passed, ISA);

        $stop;
    end

endmodule