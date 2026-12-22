// Level sensitive SR latch
module sr_latch_clock(
    input S, R,
    input CLK,
    output reg Q,
    output Qbar
);

assign Qbar = ~Q;

always@(CLK, S, R) begin
    if(CLK)begin
        case ({S,R})
            4'b00: Q <= Q; // HOLD
            4'b01: Q <= 1'b0; // RESET
            4'b10: Q <= 1'b1; // SET
            4'b11: Q <= 1'bx; // INVALID
        endcase
    end
    /* When clk = 0, if (clk) block does absolutely nothing, 
    which implicitly forces the latch to hold its previous value.*/
end

endmodule 