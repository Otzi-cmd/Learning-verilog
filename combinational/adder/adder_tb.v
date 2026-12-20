`include "adder.v"

module adder_tb;

reg [3:0] A, B;
reg Cin;
wire Cout;
wire [3:0] Sum; 

adder uut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .Cout(Cout),
    .Sum(Sum)
);

initial begin
    $dumpfile("adder.vcd");
    $dumpvars(0, adder_tb);

    A = 4'b0000; B = 4'b0010; Cin = 0; #10;
    A = 4'b0011; B = 4'b1110; Cin = 0; #10;
    A = 4'b1010; B = 4'b0110; Cin = 1; #10;
    A = 4'b1100; B = 4'b1011; Cin = 1; #10;

    $finish;
end
    
endmodule