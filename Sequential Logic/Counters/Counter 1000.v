module top_module (
    input clk,
    input reset,
    output OneHertz,
    output [2:0] c_enable
);
    // bcdcount is provided by HDLBits
    wire [3:0] ones, tens, hundreds;

    assign c_enable[0] = 1'b1;
    assign c_enable[1] = (ones == 4'd9);
    assign c_enable[2] = (ones == 4'd9) & (tens == 4'd9);
    assign OneHertz    = c_enable[2] & (hundreds == 4'd9);

    bcdcount counter0 (clk, reset, c_enable[0], ones);
    bcdcount counter1 (clk, reset, c_enable[1], tens);
    bcdcount counter2 (clk, reset, c_enable[2], hundreds);

endmodule
