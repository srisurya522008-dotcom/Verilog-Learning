module one_bit_comparator (
    input A,
    input B,
    output gt,
    output eq,
    output lt
);

wire [1:0]w;

not n1 (w[0], A);
not n2 (w[1], B);

and a1 (gt, A, w[1]);
xnor x1 (eq, A, B); 
and a2 (lt, B, w[0]);

endmodule
