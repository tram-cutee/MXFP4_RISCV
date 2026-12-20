`timescale 1ns/1ps
// Testbench doc lap cho lenh mx.fadd cua mxfp4_unit: so khop bit-exact voi golden model (mx/vectors/fadd.hex).
// Chay (tu thu muc mx/tb):  iverilog -g2012 -o tb_fadd.vvp ../rtl/mxfp4_unit.sv tb_mx_fadd.sv && vvp -n tb_fadd.vvp
// Doi thu muc vector: +vecdir=/duong/dan/  (mac dinh ../vectors/)
// Giao thuc: lenh vao tang E o chu ky c, ket qua to hop hop le o chu ky c+4 (xem tieu de mxfp4_unit.sv). Luot 1: back-to-back;
// luot 2: chen bong (valid = 0) ngau nhien va xen mx.dot (mat tien dinh) giua cac mx.fadd de kiem tra khong anh huong lan nhau.
module tb_mx_fadd;
    localparam [2:0] OP_DOT = 3'b000, OP_FADD = 3'b111;
    localparam NMAX = 40000;
    reg clk = 1'b0, rst_n = 1'b0;
    always #10 clk = ~clk;

    reg         valid;
    reg  [2:0]  funct3;
    reg  [6:0]  funct7;
    reg  [31:0] rs1, rs2, acc;
    wire [31:0] result;
    wire [2:0]  scale_ridx_a, scale_ridx_b, scale_widx;
    wire        scale_we;
    wire [7:0]  scale_wdata;

    mxfp4_unit dut (
        .clk(clk), .rst_n(rst_n), .valid(valid), .funct3(funct3), .funct7(funct7),
        .rs1(rs1), .rs2(rs2), .acc(acc), .scale_a(8'd127), .scale_b(8'd127),
        .scale_ridx_a(scale_ridx_a), .scale_ridx_b(scale_ridx_b), .result(result),
        .scale_we(scale_we), .scale_widx(scale_widx), .scale_wdata(scale_wdata)
    );

    reg [31:0] mem [0:3*NMAX+3];
    string vecdir;
    integer n, i, c, err, checked, seed, pass;
    // hang doi cua pipeline 5 tang: lenh nao vao o chu ky c thi ket qua duoc so o chu ky c+4
    reg        q_chk [0:4];            // co kiem tra hay khong (bong, mx.dot khong kiem tra)
    reg [31:0] q_exp [0:4];
    integer    q_idx [0:4];
    integer    issue, lastv;

    task automatic step_check;
        // goi o negedge: so ket qua cua lenh dang o X3 (q_*[4], da vao E cach day 4 chu ky)
        if (q_chk[4]) begin
            checked = checked + 1;
            if (result !== q_exp[4]) begin
                err = err + 1;
                if (err <= 10) $display("SAI luot %0d vec %0d: ket qua %08x, mong doi %08x", pass, q_idx[4], result, q_exp[4]);
            end
        end
    endtask

    task automatic run_pass(input integer mixed);
        integer k, j;
        begin
            for (j = 0; j < 5; j = j + 1) begin q_chk[j] = 1'b0; q_exp[j] = 0; q_idx[j] = -1; end
            k = 0; issue = 0;
            while (k < n || issue < 5) begin       // them 5 chu ky de xa het pipeline
                @(posedge clk); #1;
                // dich hang doi
                for (j = 4; j > 0; j = j - 1) begin q_chk[j] = q_chk[j-1]; q_exp[j] = q_exp[j-1]; q_idx[j] = q_idx[j-1]; end
                q_chk[0] = 1'b0; q_idx[0] = -1;
                valid = 1'b0; funct3 = OP_FADD; funct7 = 7'b0; rs1 = 32'hDEADBEEF; rs2 = 32'b0; acc = 32'hCAFEF00D;   // gia tri rac khi bong
                if (k < n) begin
                    if (mixed && ($urandom % 5 == 0)) begin
                        // bong: valid = 0
                    end else if (mixed && ($urandom % 7 == 0)) begin
                        valid = 1'b1; funct3 = OP_DOT; funct7 = 7'b0; rs1 = $urandom; rs2 = $urandom; acc = $urandom;   // mx.dot khong kiem tra
                    end else begin
                        valid = 1'b1; funct3 = OP_FADD; funct7 = 7'b0; acc = mem[3*k]; rs1 = mem[3*k+1]; rs2 = $urandom;  // rs2 khong duoc dung
                        q_chk[0] = 1'b1; q_exp[0] = mem[3*k+2]; q_idx[0] = k;
                        k = k + 1;
                    end
                end
                issue = (k < n) ? 0 : issue + 1;
                @(negedge clk);
                step_check();
            end
        end
    endtask

    initial begin
        if (!$value$plusargs("vecdir=%s", vecdir)) vecdir = "../vectors/";
        $readmemh({vecdir, "fadd.hex"}, mem);
        n = mem[0];
        // doi lai: mem[0] la N, du lieu bat dau o mem[1]; dich de de truy cap
        for (i = 0; i < 3*n; i = i + 1) mem[i] = mem[i+1];
        if (n <= 0 || n > NMAX) begin $display("LOI: so vector khong hop le (%0d)", n); $finish; end
        err = 0; checked = 0;
        valid = 1'b0; funct3 = OP_FADD; funct7 = 7'b0; rs1 = 0; rs2 = 0; acc = 0;
        #55 rst_n = 1'b1;
        pass = 1; run_pass(0);
        $display("Luot 1 (back-to-back): %0d ket qua da kiem tra, loi tich luy = %0d", checked, err);
        pass = 2; run_pass(1);
        $display("Luot 2 (bong + mx.dot xen): tong %0d ket qua da kiem tra, loi tich luy = %0d", checked, err);
        if (err == 0 && checked == 2*n) $display("PASS: mx.fadd khop bit-exact voi golden (%0d vector x 2 luot)", n);
        else                            $display("FAIL: %0d loi, da kiem tra %0d / %0d", err, checked, 2*n);
        $finish;
    end
    initial begin #2000000000; $display("TIMEOUT"); $finish; end
endmodule
