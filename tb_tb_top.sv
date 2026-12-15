module tb_tb_top();

reg clk, rst_n;  // input cho DUT
wire [31:0] WriteDataMem, ALUResult;
wire MemWrite;

top dut(
    .clk(clk), 
    .rst_n(rst_n), 
    .MemWriteM(MemWrite), 
    .DataAdrM(ALUResult), 
    .WriteDataM(WriteDataMem)
);

// reset
initial begin
    rst_n = 0; 
    #5; 
    rst_n = 1;
end

// generate clock
always begin
    clk = 1; #5; 
    clk = 0; #5;
end
// timeout sau 1000000 ns
initial begin
    #200000;
    $display("Simulation stopped: Timeout reached (1000000 ns)");
    $stop;
end

initial $readmemh("F:\\Pipeline_FINAL\\testbench\\instructions.txt",dut.imem.RAM);

// check results
always @(posedge clk) begin
    if (MemWrite) begin
         $display(" ALUResult=%0d, WriteDataMem=%0d, MemWrite=%b", 
             ALUResult, WriteDataMem, MemWrite);
        if (ALUResult == 100 && WriteDataMem == 25) begin
            $display("Simulation succeeded");
            $stop;
        end else if (ALUResult !== 96) begin
            $display("Simulation failed");
            $stop;
        end
        
    end
end

endmodule