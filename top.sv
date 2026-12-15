module top(
    input clk, rst_n,
    output [31:0] DataAdrM, WriteDataM,
    output MemWriteM
);
    // Ban do bo nho:
    //   0x00000000 - 0x0000FFFF : imem (code)
    //   0x00010000 - 0x0001FFFF : dmem (data, stack)
    //   0x10000008              : bo dem cycle (chi doc)
    wire [31:0] PCF, instrF, ReadDataM, DmemRdM;
    wire [3:0]  ByteEnM;

    riscv_32i rv (
        .clk(clk),
        .rst_n(rst_n),
        .PCF(PCF),
        .instrF(instrF),
        .MemWriteM(MemWriteM),
        .ALUResultM(DataAdrM),
        .WriteDataM(WriteDataM),
        .ByteEnM(ByteEnM),
        .ReadDataM(ReadDataM)
    );

    imem imem (
        .a(PCF),
        .rd(instrF)
    );

    wire dsel = (DataAdrM[31:16] == 16'h0001);   // dia chi nam trong dmem
    wire tsel = (DataAdrM == 32'h10000008);      // thanh ghi bo dem cycle

    dmem dmem (
        .clk(clk),
        .a(DataAdrM),
        .wd(WriteDataM),
        .rd(DmemRdM),
        .we(MemWriteM & dsel),
        .be(ByteEnM)
    );

    // Bo dem cycle: dem tu luc het reset, dung de do hieu nang (CoreMark)
    reg [31:0] cycle_cnt;
    always @(posedge clk or negedge rst_n)
        if (!rst_n) cycle_cnt <= 32'd0;
        else        cycle_cnt <= cycle_cnt + 32'd1;

    assign ReadDataM = tsel ? cycle_cnt : DmemRdM;

endmodule
