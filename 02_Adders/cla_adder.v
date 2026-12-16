module cla_adder (
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] Sum,
    output Cout
);

wire [3:0] G; // Generate signals
wire [3:0] P; // Propagate signals
wire [4:0] C; // Carry signals

assign G = A & B; // Generate signals
assign P = A ^ B; // Propagate signals

assign C[0] = Cin; // Initial carry input
assign C[1] = G[0] | (P[0] & C[0]); // Carry for bit 1
assign C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & C[0]); // Carry for bit 2
assign C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & C[0]); // Carry for bit 3
assign C[4] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & C[0]); // Final carry output

assign Sum = P ^ C[3:0]; // Sum calculation
assign Cout = C[4]; // Final carry output

endmodule
