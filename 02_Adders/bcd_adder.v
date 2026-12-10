module bcd_adder (
    input [3:0] a_bcd,
    input [3:0] b_bcd,
    input cin,
    output [3:0] sum_bcd,
    output cout
);

wire [3:0] sum_temp;
wire cout_temp;
wire w1, w2, w3;
wire [3:0] b_rca_2;

assign b_rca_2[3] = 1'b0;
assign b_rca_2[2] = w3;
assign b_rca_2[1] = w3;
assign b_rca_2[0] = 1'b0;
assign cout = w3;

ripple_carry_adder rca1 (
    .A(a_bcd),
    .B(b_bcd),
    .Cin(cin),
    .S(sum_temp),
    .Cout(cout_temp)
);

and a1 (w1, sum_temp[3], sum_temp[2]);
and a2 (w2, sum_temp[3], sum_temp[1]);
or o1 (w3, w1, w2, cout_temp);

ripple_carry_adder rca2 (
    .A(sum_temp),
    .B(b_rca_2),
    .Cin(1'b0),
    .S(sum_bcd),
    .Cout()
);

endmodule
