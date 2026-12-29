module gated_sr_nor_latch (
    input S,
    input R,
    input enable,
    output Q,
    output Q_bar
);

wire S_int, R_int;

and (S_int, S, enable);
and (R_int, R, enable);

nor (Q, R_int, Q_bar);
nor (Q_bar, S_int, Q);

endmodule
