module regfile (
    input clk, we3,
    input logic [4:0] a1, a2, a3,
    input logic [4:0] a4,                 // MXFP4: cong doc thu 3 (toan hang acc = rd)
    input logic [31:0] wd3,
    output logic [31:0] rd1, rd2,
    output logic [31:0] rd4               // MXFP4
);

    reg [31:0] rf [0:31];
    integer i;
    initial for (i = 0; i < 32; i = i + 1) rf[i] = 32'b0;   // mo phong: tranh gia tri X

    always @(posedge clk) begin
        if(we3 && a3 != 5'd0) begin
             rf[a3] <= wd3;
             rf[0] <= 0;
        end
    end

    always @(negedge clk) begin
        // bypass: neu dang ghi cung thanh ghi (lenh o tang WB) thi lay luon gia tri moi
        rd1 <= (a1 != 0) ? ((we3 && a3 == a1) ? wd3 : rf[a1]) : 0;
        rd2 <= (a2 != 0) ? ((we3 && a3 == a2) ? wd3 : rf[a2]) : 0;
        rd4 <= (a4 != 0) ? ((we3 && a3 == a4) ? wd3 : rf[a4]) : 0;   // MXFP4
    end
    
endmodule