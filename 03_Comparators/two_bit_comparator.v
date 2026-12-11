module two_bit_comparator (
    input [1:0] A,
    input [1:0] B,
    output wire gt,
    output wire eq,
    output wire lt
);

wire [11:0] W;

not n1 (W[0], A[0]);
not n2 (W[1], A[1]);
not n3 (W[2], B[0]);
not n4 (W[3], B[1]);

and a1 (W[4], A[1], W[3]);
and a2 (W[5], A[0], W[2], W[3]);
and a3 (W[6], A[1], A[0], W[2]);
or o1 (gt, W[4], W[5], W[6]);

xnor x1 (W[7], A[0], B[0]);
xnor x2 (W[8], A[1], B[1]);
and o2 (eq, W[7], W[8]);

and a4 (W[9], W[1], B[1]);
and a5 (W[10], W[0], W[1], B[0]);
and a6 (W[11], W[0], B[0], B[1]);
or o3 (lt, W[9], W[10], W[11]);

endmodule
