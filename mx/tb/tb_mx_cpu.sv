`timescale 1ns/1ps
// Testbench cho CPU da them MXFP4 (chay tren top). Chay chuong trinh tu kiem (mx/tests/p3_*.S), kiem tra:
//   - ma thoat = 0 (chuong trinh tu so sanh ket qua voi golden, sai thi tra ma cua CHK bi sai)
//   - co sticky illegal_seen dung nhu ky vong (+expect_illegal=0|1) va so lenh illegal den tang E (+illegal_count=N)
//   - bat bien moi chu ky:  (1) khong bao gio StallF & PCSrcE cung luc (stall thang flush se lam mat branch)
//                           (2) forward tu tang M khong bao gio lay tu lenh load/MX (ket qua chua co o dau M)
//                           (3) scale_we cua khoi MX == ScaleWriteM & ~ScaleLoadM (mx.lds ghi scale o W, khong qua khoi MX), chi so ghi trung nhau
//                               va mx.sts khong ghi scale / GPR
//                           (4) PC khong bi X
//                           (5) lw/sw trong chuong trinh khong lech can le (dmem bo qua addr[1:0] nen se sai ma khong bao loi)
//   0x10000000: ghi 1 ky tu (in ra)      0x10000004: ghi ma thoat, ket thuc mo phong      0x10000008: bo dem cycle (doc)
module tb_mx_cpu;
    parameter CLK_PERIOD = 20;
    parameter MAX_CYCLES = 2_000_000;

    reg clk, rst_n;
    wire [31:0] DataAdrM, WriteDataM;
    wire MemWriteM;
    integer cycles, errors;

    top dut (.clk(clk), .rst_n(rst_n), .DataAdrM(DataAdrM), .WriteDataM(WriteDataM), .MemWriteM(MemWriteM));

    initial begin clk = 0; forever #(CLK_PERIOD/2) clk = ~clk; end
    initial begin rst_n = 0; cycles = 0; errors = 0; #(5*CLK_PERIOD) rst_n = 1; end
    always @(posedge clk) if (rst_n) cycles <= cycles + 1;

    // ---- thong ke
    integer stall_cnt, scale_stall_cnt, lw_stall_cnt, flush_cnt, illegal_cnt;
    initial begin stall_cnt = 0; scale_stall_cnt = 0; lw_stall_cnt = 0; flush_cnt = 0; illegal_cnt = 0; end
    always @(posedge clk) if (rst_n) begin
        if (dut.rv.hazard_unit.StallF)    stall_cnt       <= stall_cnt + 1;
        if (dut.rv.hazard_unit.scaleStall) scale_stall_cnt <= scale_stall_cnt + 1;
        if (dut.rv.hazard_unit.lwStall)   lw_stall_cnt    <= lw_stall_cnt + 1;
        if (dut.rv.datapath.PCSrcE)       flush_cnt       <= flush_cnt + 1;
        if (dut.rv.control_unit.IllegalE) illegal_cnt     <= illegal_cnt + 1;
    end

    // ---- bat bien (kiem tra o canh xuong, khi cac tin hieu tu thanh ghi da on dinh)
    wire mx_uses_rd_E = dut.rv.datapath.MXValidE && (dut.rv.datapath.funct3E == 3'b000 ||
                                                     dut.rv.datapath.funct3E == 3'b001 ||
                                                     dut.rv.datapath.funct3E == 3'b011);
    task fail(input [255:0] msg);
        begin
            errors = errors + 1;
            if (errors <= 10) $display("[LOI] chu ky %0d: %0s", cycles, msg);
        end
    endtask
    always @(negedge clk) if (rst_n) begin
        if (dut.rv.hazard_unit.StallF && dut.rv.datapath.PCSrcE) fail("StallF va PCSrcE cung luc");
        if ((dut.rv.hazard_unit.ForwardAE == 2'b10 || dut.rv.hazard_unit.ForwardBE == 2'b10 ||
             (dut.rv.hazard_unit.ForwardCE == 2'b10 && mx_uses_rd_E)) && dut.rv.control_unit.ResultSrcM[0])
            fail("forward tu M lay tu load/MX");
        if (dut.rv.datapath.mx_unit.scale_we !== (dut.rv.control_unit.ScaleWriteM && !dut.rv.control_unit.ScaleLoadM)) fail("scale_we != ScaleWriteM & ~ScaleLoadM");
        if (dut.rv.datapath.mx_unit.scale_we && dut.rv.datapath.mx_unit.scale_widx !== dut.rv.control_unit.ScaleIdxM)
            fail("scale_widx != ScaleIdxM");
        if (dut.rv.control_unit.ScaleStoreM && (dut.rv.control_unit.ScaleWriteM || dut.rv.control_unit.RegWriteM)) fail("mx.sts ghi scale/GPR");
        if (dut.rv.control_unit.ScaleLoadM && (!dut.rv.control_unit.ScaleWriteM || dut.rv.control_unit.RegWriteM || dut.MemWriteM)) fail("mx.lds sai tin hieu");
        if (^dut.rv.datapath.PCF === 1'bx) fail("PCF la X");
        if (dut.MemWriteM && dut.rv.datapath.funct3M == 3'b010 && dut.DataAdrM[1:0] != 2'b00) fail("sw lech can le");
        if (dut.rv.control_unit.ResultSrcM == 2'b01 && dut.rv.datapath.funct3M == 3'b010 && dut.DataAdrM[1:0] != 2'b00) fail("lw lech can le");
    end

    // ---- bat bien kien truc B (Phase 6): kenh ghi MX vao W
    //  (1) khong co hai nguon ghi GPR cung chu ky (MX o X3 va lenh thuong o M ghi rd != x0)
    //  (2) moi lenh MX ghi GPR duoc ghi dung mot lan, dung rd, dung 4 chu ky sau khi vao E (E,M,X1,X2,X3,W)
    //  (3) tag MX khong bao gio co rd = x0; khong co ghi GPR nao vao W voi ResultSrcW = 11 ma khong co lenh MX
    reg mx_w_expected; reg [4:0] mx_w_rd;
    reg [4:0] sh_rd [0:3]; reg [3:0] sh_v;
    integer mx_issued, mx_committed;
    initial begin mx_issued = 0; mx_committed = 0; sh_v = 4'b0; end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin sh_v <= 4'b0; end
        else begin
            sh_v <= {sh_v[2:0], dut.rv.control_unit.MXWriteE};
            sh_rd[0] <= dut.rv.datapath.RdE; sh_rd[1] <= sh_rd[0]; sh_rd[2] <= sh_rd[1]; sh_rd[3] <= sh_rd[2];
            if (dut.rv.control_unit.MXWriteE) mx_issued <= mx_issued + 1;
        end
    end
    // lenh MX o E tai chu ky t: o X3 tai t+4 (sh_v[3], sh_rd[3]), o W tai t+5 (mx_w_expected, mx_w_rd)
    always @(negedge clk) if (rst_n) begin
        if (dut.rv.control_unit.MXWriteX3 !== sh_v[3]) fail("MXWriteX3 khong khop lich E+4");
        if (sh_v[3] && dut.rv.datapath.RdX3 !== sh_rd[3]) fail("RdX3 khong khop rd cua lenh MX");
        if (dut.rv.control_unit.MXWriteX3 && dut.rv.control_unit.RegWriteM && dut.rv.datapath.RdM != 5'd0) fail("hai nguon ghi W cung chu ky (MX va lenh thuong)");
        if (dut.rv.control_unit.MXWriteE && dut.rv.datapath.RdE == 5'd0) fail("tag MX voi rd = x0");
        if (dut.rv.control_unit.RegWriteW && dut.rv.control_unit.ResultSrcW == 2'b11 && !mx_w_expected) fail("ghi W kieu MX khong co lenh MX");
        if (!dut.rv.control_unit.RegWriteW && mx_w_expected) fail("ket qua MX khong duoc ghi o W");
        if (mx_w_expected && dut.rv.datapath.RdW !== mx_w_rd) fail("RdW sai o W cho ket qua MX");
        if (dut.rv.hazard_unit.mxStall && dut.rv.datapath.PCSrcE) fail("mxStall va PCSrcE cung luc");
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin mx_w_expected <= 1'b0; mx_w_rd <= 5'd0; end
        else begin
            mx_w_expected <= dut.rv.control_unit.MXWriteX3; mx_w_rd <= dut.rv.datapath.RdX3;
            if (dut.rv.control_unit.MXWriteX3) mx_committed <= mx_committed + 1;
        end
    end

    reg [255:0] dummy;
    integer expect_ill, expect_ill_cnt;
    initial begin
        if (!$value$plusargs("expect_illegal=%d", expect_ill)) expect_ill = 0;
        if (!$value$plusargs("illegal_count=%d", expect_ill_cnt)) expect_ill_cnt = -1;
    end

    always @(posedge clk) begin
        if (rst_n && MemWriteM) begin
            if (DataAdrM == 32'h10000000) $write("%c", WriteDataM[7:0]);
            if (DataAdrM == 32'h10000004) begin
                $display("[SIM] ma thoat = %0d (0 = dung), %0d chu ky, StallF %0d (scaleStall %0d, lwStall %0d), flush %0d",
                         WriteDataM, cycles, stall_cnt, scale_stall_cnt, lw_stall_cnt, flush_cnt);
                $display("[SIM] illegal_seen = %b (ky vong %0d), so lenh illegal den tang E = %0d", dut.rv.control_unit.illegal_seen, expect_ill, illegal_cnt);
                $display("[SIM] MX ghi GPR: %0d lenh vao E, %0d lenh den W (con <= 4 dang bay)", mx_issued, mx_committed);
                if (mx_issued - mx_committed > 4 || mx_issued < mx_committed) begin errors = errors + 1; $display("[LOI] so lenh MX vao E va den W lech"); end
                if (WriteDataM != 0) errors = errors + 1;
                if (dut.rv.control_unit.illegal_seen !== expect_ill[0]) begin errors = errors + 1; $display("[LOI] illegal_seen sai"); end
                if (expect_ill_cnt >= 0 && illegal_cnt != expect_ill_cnt) begin errors = errors + 1; $display("[LOI] so lenh illegal %0d != %0d", illegal_cnt, expect_ill_cnt); end
                if (errors == 0) $display("PASS");
                else             $display("FAIL: %0d loi", errors);
                $finish;
            end
        end
        if (cycles >= MAX_CYCLES) begin
            $display("TIMEOUT sau %0d chu ky, PC = 0x%08x", cycles, dut.PCF);
            $display("FAIL: timeout");
            $finish;
        end
    end
endmodule
