module adder (
    input [3:0] A, B,
    input Cin,
    output reg Cout,
    output reg [3:0] Sum
);
always @(*) begin
    {Cout, Sum} = A + B + Cin;
end
    
endmodule