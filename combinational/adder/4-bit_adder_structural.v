module full_adder(
    input A, B, Cin,
    output Cout, Sum
);
assign Sum = A ^ B ^ Cin;
assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

module adder_4bit(
    input [3:0] A, B,
    input Cin,
    output [4:0] Result
);
wire Cout;
wire [3:0] Sum;
wire C1, C2, C3;

full_adder fa0(A[0], B[0], Cin, C1, Sum[0]);
full_adder fa1(A[1], B[1], C1, C2, Sum[1]);
full_adder fa2(A[2], B[2], C2, C3, Sum[2]);
full_adder fa3(A[3], B[3], C3, Cout, Sum[3]);

assign Result = {Cout, Sum};

endmodule