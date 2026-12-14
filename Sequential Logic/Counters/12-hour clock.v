module top_module (
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);
    wire min_tick  = ena & (ss == 8'h59);
    wire hour_tick = min_tick & (mm == 8'h59);

    // Add 1 to a two-digit BCD value
    function [7:0] bcd_inc;
        input [7:0] v;
        bcd_inc = (v[3:0] == 4'd9) ? {v[7:4] + 4'd1, 4'd0} : v + 8'd1;
    endfunction

    always @(posedge clk) begin
        if (reset) begin
            pm <= 1'b0;
            hh <= 8'h12;
            mm <= 8'h00;
            ss <= 8'h00;
        end else begin
            if (ena)
                ss <= (ss == 8'h59) ? 8'h00 : bcd_inc(ss);
            if (min_tick)
                mm <= (mm == 8'h59) ? 8'h00 : bcd_inc(mm);
            if (hour_tick) begin
                hh <= (hh == 8'h12) ? 8'h01 : bcd_inc(hh);
                if (hh == 8'h11)
                    pm <= ~pm;
            end
        end
    end

endmodule
