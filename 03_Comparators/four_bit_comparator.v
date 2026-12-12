module four_bit_comparator (
    input [3:0] A,
    input [3:0] B,
    output G,
    output E,
    output L
);

wire [3:0] g, e, l;

genvar i;

generate
    for (i = 0; i < 4; i = i + 1) begin : COMP
        one_bit_comparator uut (
            .A(A[i]),
            .B(B[i]),
            .G(g[i]),
            .E(e[i]),
            .L(l[i])
        );
    end
endgenerate

assign G = g[3] | (e[3] & g[2]) |
           (e[3] & e[2] & g[1]) |
           (e[3] & e[2] & e[1] & g[0]);

assign E = e[3] & e[2] & e[1] & e[0];

assign L = l[3] | (e[3] & l[2]) |
           (e[3] & e[2] & l[1]) |
           (e[3] & e[2] & e[1] & l[0]);

endmodule
