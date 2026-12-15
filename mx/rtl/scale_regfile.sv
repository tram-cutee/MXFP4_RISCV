// MXFP4: scale register file, 8 thanh ghi x 8 bit (UE8M0), reset ve 127 (= 2^0).
// 3 cong doc to hop (doc o tang M: 2 cho khoi MX, 1 cho mx.sts), 1 cong ghi dong bo (ghi o tang W, canh len cua clk).
// Hazard giua lenh ghi va lenh doc duoc Hazard_Unit xu ly bang scoreboard stall, nen khong co bypass o day.
module scale_regfile (
    input        clk, rst_n,
    input        we,
    input  [2:0] widx,
    input  [7:0] wdata,
    input  [2:0] ridx_a, ridx_b,
    output [7:0] rdata_a, rdata_b,
    input  [2:0] ridx_s,          // cong doc thu 3, cho mx.sts (doc o tang M)
    output [7:0] rdata_s
);
    reg [7:0] sr [0:7];
    integer i;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < 8; i = i + 1) sr[i] <= 8'd127;
        end else if (we) begin
            sr[widx] <= wdata;
        end
    end

    assign rdata_a = sr[ridx_a];
    assign rdata_b = sr[ridx_b];
    assign rdata_s = sr[ridx_s];
endmodule
