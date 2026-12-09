module ripple_carry_adder (
    input  [3:0] A,
    input  [3:0] B,
    input Cin,
    output [3:0] S,
    output Cout
);

wire C1, C2, C3;

fa_using_2ha fa1 ( A[0], B[0], Cin, S[0], C1 );
fa_using_2ha fa2 ( A[1], B[1], C1, S[1], C2 );
fa_using_2ha fa3 ( A[2], B[2], C2, S[2], C3 );
fa_using_2ha fa4 ( A[3], B[3], C3, S[3], Cout);

endmodule
