module top_module (
    input [7:0] a,
    input [7:0] b,
    input [7:0] c,
    input [7:0] d,
    output [7:0] min
);
    wire [7:0] m1 = (a < b) ? a : b;
    wire [7:0] m2 = (c < d) ? c : d;
    assign min = (m1 < m2) ? m1 : m2;
endmodule
