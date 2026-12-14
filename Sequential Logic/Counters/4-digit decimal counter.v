module top_module (
    input clk,
    input reset,
    output [3:1] ena,
    output reg [15:0] q
);
    assign ena[1] = (q[3:0] == 4'd9);
    assign ena[2] = ena[1] & (q[7:4] == 4'd9);
    assign ena[3] = ena[2] & (q[11:8] == 4'd9);

    wire [3:0] en = {ena, 1'b1};
    integer i;

    always @(posedge clk) begin
        for (i = 0; i < 4; i = i + 1) begin
            if (reset)
                q[4*i +: 4] <= 4'd0;
            else if (en[i])
                q[4*i +: 4] <= (q[4*i +: 4] == 4'd9) ? 4'd0 : q[4*i +: 4] + 4'd1;
        end
    end

endmodule
