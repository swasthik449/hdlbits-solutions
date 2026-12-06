module top_module (
    input [99:0] a,
    input [99:0] b,
    input cin,
    output [99:0] cout,
    output [99:0] sum
);
    genvar i;
    generate
        for (i = 0; i < 100; i = i + 1) begin : fa
            wire c_in;
            if (i == 0) assign c_in = cin;
            else        assign c_in = cout[i-1];
            assign sum[i]  = a[i] ^ b[i] ^ c_in;
            assign cout[i] = (a[i] & b[i]) | (a[i] & c_in) | (b[i] & c_in);
        end
    endgenerate
endmodule
