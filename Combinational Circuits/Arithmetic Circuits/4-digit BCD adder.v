module top_module (
    input [15:0] a,
    input [15:0] b,
    input cin,
    output cout,
    output [15:0] sum
);
    wire [4:0] c;
    assign c[0] = cin;
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : digit
            bcd_fadd u(.a(a[4*i +: 4]), .b(b[4*i +: 4]), .cin(c[i]),
                       .cout(c[i+1]), .sum(sum[4*i +: 4]));
        end
    endgenerate
    assign cout = c[4];
endmodule
