// Level sensitive SR latch
module sr_latch_clock(
    input S, R,
    input CLK,
    output Q, Qbar
);
wire s, r;

assign s = ~(S & CLK);
assign r = ~(R & CLK);

assign Q = ~(s & Qbar);
assign Qbar = ~(r & Q);

endmodule 