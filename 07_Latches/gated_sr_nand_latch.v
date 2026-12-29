module gated_sr_nand_latch(
    input enable,
    input S,
    input R,
    output Q,
    output Qbar
);

wire S_int;
wire R_int;

nand n1(S_int, S, enable);
nand n2(R_int, R, enable);

nand n3(Q, S_int, Qbar);
nand n4(Qbar, R_int, Q);

endmodule
