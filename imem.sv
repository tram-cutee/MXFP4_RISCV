module imem #(
    parameter AW = 14,                   // 2^14 word = 64 KB
    parameter INIT_FILE = "imem.hex"     // file chuong trinh (moi dong 1 lenh 32 bit, hex)
)(
    input [31:0] a, 
    output logic [31:0] rd
);

reg [31:0] RAM[0:(1<<AW)-1];

integer i;
initial begin
    for (i = 0; i < (1<<AW); i = i + 1) RAM[i] = 32'h00000013;   // nop (addi x0,x0,0)
    $readmemh(INIT_FILE, RAM);
end

assign rd = RAM[a[AW+1:2]];

endmodule
