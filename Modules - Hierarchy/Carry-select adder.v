module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire c1;
    wire [15:0] s0, s1;
    add16 lo (.a(a[15:0]),  .b(b[15:0]),  .cin(1'b0), .sum(sum[15:0]), .cout(c1));
    add16 hi0(.a(a[31:16]), .b(b[31:16]), .cin(1'b0), .sum(s0), .cout());
    add16 hi1(.a(a[31:16]), .b(b[31:16]), .cin(1'b1), .sum(s1), .cout());
    assign sum[31:16] = c1 ? s1 : s0;
endmodule
