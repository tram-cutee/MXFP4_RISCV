module dmem #(
    parameter AW = 14,                   // 2^14 word = 64 KB
    parameter INIT_FILE = "dmem.hex"     // du lieu khoi tao (.rodata, .data)
)(
    input clk, we, 
    input  [3:0]  be,                    // byte enable (sb, sh, sw)
    input  [31:0] a, wd, 
    output [31:0] rd
);

reg [31:0] RAM[0:(1<<AW)-1];

integer i;
initial begin
    for (i = 0; i < (1<<AW); i = i + 1) RAM[i] = 32'b0;
    $readmemh(INIT_FILE, RAM);
end

assign rd = RAM[a[AW+1:2]];

always_ff @(posedge clk)
    if (we) begin
        if (be[0]) RAM[a[AW+1:2]][7:0]   <= wd[7:0];
        if (be[1]) RAM[a[AW+1:2]][15:8]  <= wd[15:8];
        if (be[2]) RAM[a[AW+1:2]][23:16] <= wd[23:16];
        if (be[3]) RAM[a[AW+1:2]][31:24] <= wd[31:24];
    end
endmodule
