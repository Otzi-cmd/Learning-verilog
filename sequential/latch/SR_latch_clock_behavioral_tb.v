`include "latch.v"

module sr_latch_clock_tb;

reg S, R, CLK;
wire Q, Qbar;

sr_latch_clock uut(
    .S(S),
    .R(R),
    .CLK(CLK),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin
    $dumpfile("sr_latch_clock.vcd");
    $dumpvars(0, sr_latch_clock_tb);

    // Initial state
    CLK = 0; S = 0; R = 0; #10;

    // CLK = 1, Set
    CLK = 1; S = 1; R = 0; #10;

    // Hold
    S = 0; R = 0; #10;

    // CLK = 1, Reset
    S = 0; R = 1; #10;

    // Hold
    S = 0; R = 0; #10;

    // CLK = 0, inputs change but Q should hold
    CLK = 0; S = 1; R = 0; #10;

    // CLK = 1, Set again
    CLK = 1; S = 1; R = 0; #10;

    // Invalid condition
    S = 1; R = 1; #10;

    $finish;

end
endmodule 