`timescale 1ns/1ps

module tb_top;

    // =======================
    // Parameters
    // =======================
    parameter CLK_PERIOD = 10;    // 100 MHz
    parameter ISA        = 29;    // Number of ISAs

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
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_lw_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_lw_golden.txt", golden_reg[k]);
            end
            1: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_addi_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_addi_golden.txt", golden_reg[k]);
            end
            2: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slli_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slli_golden.txt", golden_reg[k]);
            end
            3: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slti_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slti_golden.txt", golden_reg[k]);
            end
            4: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sltiu_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sltiu_golden.txt", golden_reg[k]);
            end
            5: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_xori_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_xori_golden.txt", golden_reg[k]);
            end
            6: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srli_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srli_golden.txt", golden_reg[k]);
            end
            7: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srai_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srai_golden.txt", golden_reg[k]);
            end
            8: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_ori_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_ori_golden.txt", golden_reg[k]);
            end
            9: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_andi_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_andi_golden.txt", golden_reg[k]);
            end
            10: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sw_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sw_golden.txt", golden_reg[k]);
            end
            11: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_add_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_add_golden.txt", golden_reg[k]);
            end
            12: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sub_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sub_golden.txt", golden_reg[k]);
            end
            13: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sll_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sll_golden.txt", golden_reg[k]);
            end
            14: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slt_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_slt_golden.txt", golden_reg[k]);
            end
            15: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sltu_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sltu_golden.txt", golden_reg[k]);
            end
            16: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_xor_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_xor_golden.txt", golden_reg[k]);
            end
            17: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srl_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_srl_golden.txt", golden_reg[k]);
            end
            18: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sra_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_sra_golden.txt", golden_reg[k]);
            end
            19: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_or_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_or_golden.txt", golden_reg[k]);
            end
            20: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_and_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_and_golden.txt", golden_reg[k]);
            end
            21: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_auipc_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_auipc_golden.txt", golden_reg[k]);
            end
            22: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_lui_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_lui_golden.txt", golden_reg[k]);
            end
            23: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_beq_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_beq_golden.txt", golden_reg[k]);
            end
            24: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_bne_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_bne_golden.txt", golden_reg[k]);
            end
            25: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_blt_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_blt_golden.txt", golden_reg[k]);
            end
            26: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_bge_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_bge_golden.txt", golden_reg[k]);
            end
            27: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_jalr_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_jalr_golden.txt", golden_reg[k]);
            end
            28: begin
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_jal_test.txt", test_reg[k]);
                $readmemh("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_regfile_jal_golden.txt", golden_reg[k]);
				end
				endcase
			end
    endtask
	 
		task display_isa;
			input integer isa;
            case(isa)
				0:	$display("\n==== Loading lw ====");
            1:	$display("\n==== Loading addi ====");
            2: $display("\n==== Loading slli ====");
            3: $display("\n==== Loading slti ====");
            4: $display("\n==== Loading sltiu ====");
            5: $display("\n==== Loading xori ====");
            6: $display("\n==== Loading srli ====");
            7: $display("\n==== Loading srai ====");
            8: $display("\n==== Loading ori ====");
            9: $display("\n==== Loading andi ====");
            10: $display("\n==== Loading sw ====");
            11: $display("\n==== Loading add ====");
            12: $display("\n==== Loading sub ====");
            13: $display("\n==== Loading sll ====");
            14: $display("\n==== Loading slt ====");
            15: $display("\n==== Loading sltu ====");
            16: $display("\n==== Loading xor ====");
            17: $display("\n==== Loading srl ====");
            18: $display("\n==== Loading sra ====");
            19: $display("\n==== Loading or ====");
            20: $display("\n==== Loading and ====");
            21: $display("\n==== Loading auipc ====");
            22: $display("\n==== Loading lui ====");
            23: $display("\n==== Loading beq ====");
            24: $display("\n==== Loading bne ====");
            25: $display("\n==== Loading blt ====");
            26: $display("\n==== Loading bge ====");
            27: $display("\n==== Loading jalr ====");
            28: $display("\n==== Loading jal ====");
			endcase
    endtask

    // =======================
    // Main testbench loop
    // =======================
    logic [31:0] ins [0:ISA-1];
    logic [31:0] golden_reg [0:ISA-1][0:31];
	 logic [31:0] test_reg [0:ISA-1][0:31];
	 logic [31:0] golden_dmem [0:1][0:31];
	 logic [31:0] test_dmem [0:1][0:31];
    integer i, j;
	 integer pass_count, fail_count;

    initial begin
			// Load test vectors 
			$readmemb("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_ins.txt",ins);
			$readmemb("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_dmem_lw_golden.txt",golden_dmem[0]);
			$readmemb("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_dmem_sw_golden.txt",golden_dmem[1]);
			$readmemb("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_dmem_lw_test.txt",test_dmem[0]);
			$readmemb("F:\\Pipeline_FINAL\\testbench\\Processor\\testvector_dmem_sw_test.txt",test_dmem[1]);
			load_test_vectors();			
			for (j = 0; j < ISA; j = j + 1) begin
				
				rst_n = 1'b0;
				#(CLK_PERIOD);
				rst_n = 1'b1;
				
				// Load test vectors into regfile, IMEM
				display_isa(j);
            dut.imem.RAM[0] = ins[j];
				dut.rv.datapath.regfile.rf = test_reg[j];
				if(j == 0) //lw
					dut.dmem.RAM = test_dmem[0];
				else if(j == 10) //sw
					dut.dmem.RAM = test_dmem[1];
            // Wait for pipeline to finish
				pass_count = 0;
				fail_count = 0;
            #100;
				
				if(j == 0) //lw
					if(dut.dmem.RAM === golden_dmem[0])
						$display("DRAM_MATCH");
					else
						$display("DRAM_MISMATCH");
				else if(j == 10) //sw
					if(dut.dmem.RAM === golden_dmem[1])
						$display("DRAM_MATCH");
					else
						$display("DRAM_MISMATCH");	
						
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