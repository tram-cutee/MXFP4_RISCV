`timescale 1ns/1ps
// Testbench chay chuong trinh bare-metal (CoreMark hoac chuong trinh kiem tra) tren top.sv
//   0x10000000 : ghi 1 ky tu -> in ra man hinh (khong can UART)
//   0x10000004 : ghi ma thoat -> ket thuc mo phong
module tb_coremark;

    parameter CLK_PERIOD  = 20;            // 50 MHz (DE2-115)
    parameter MAX_CYCLES  = 500_000_000;   // chong treo

    reg clk, rst_n;
    wire [31:0] DataAdrM, WriteDataM;
    wire MemWriteM;
    integer cycles;

    top dut (
        .clk(clk), .rst_n(rst_n),
        .DataAdrM(DataAdrM), .WriteDataM(WriteDataM), .MemWriteM(MemWriteM)
    );

    initial begin clk = 0; forever #(CLK_PERIOD/2) clk = ~clk; end

    initial begin
        rst_n = 0; cycles = 0;
        #(5*CLK_PERIOD) rst_n = 1;
    end

    always @(posedge clk) if (rst_n) cycles <= cycles + 1;

    // Dem stall (load-use) va flush (branch/jump) de tinh so lenh va CPI
    integer stall_cnt, flush_cnt;
    initial begin stall_cnt = 0; flush_cnt = 0; end
    always @(posedge clk) if (rst_n) begin
        if (dut.rv.hazard_unit.StallF) stall_cnt <= stall_cnt + 1;
        if (dut.rv.datapath.PCSrcE)    flush_cnt <= flush_cnt + 1;
    end

    // vet thuc thi (bat bang +trace): PC o tang F, lenh o tang D, nhay/branch o tang E
    always @(posedge clk) if (rst_n && $test$plusargs("trace") && cycles < 120)
        $display("c=%0d PCF=%08x instrD=%08x PCSrcE=%b ALUM=%08x RegWM=%b RdM=%0d RdW=%0d ResW=%08x",
                 cycles, dut.rv.datapath.PCF, dut.rv.datapath.instrD, dut.rv.datapath.PCSrcE,
                 dut.rv.datapath.ALUResultM, dut.rv.datapath.RegWriteW, dut.rv.datapath.RdM,
                 dut.rv.datapath.RdW, dut.rv.datapath.ResultW);

    always @(posedge clk) begin
        if (rst_n && MemWriteM) begin
            if (DataAdrM == 32'h10000000) $write("%c", WriteDataM[7:0]);
            if (DataAdrM == 32'h10000004) begin
                $display("\n[SIM] Ket thuc: ma thoat = %0d, tong so cycle = %0d", WriteDataM, cycles);
                $display("[SIM] load-use stall = %0d, branch/jump flush = %0d", stall_cnt, flush_cnt);
                $display("[SIM] so lenh (uoc tinh) = %0d, CPI = %f", cycles - stall_cnt - 2*flush_cnt - 4,
                         $itor(cycles) / $itor(cycles - stall_cnt - 2*flush_cnt - 4));
                $finish;
            end
        end
        if (cycles >= MAX_CYCLES) begin
            $display("\n[SIM] TIMEOUT sau %0d cycle, PC = 0x%08x", cycles, dut.PCF);
            $finish;
        end
    end
endmodule
