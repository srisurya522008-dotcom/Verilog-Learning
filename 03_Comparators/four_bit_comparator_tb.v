module four_bit_comparator_tb;

reg [3:0] A;
reg [3:0] B;
wire G;
wire E;
wire L;

four_bit_comparator uut (
    .A(A),
    .B(B),
    .G(G),
    .E(E),
    .L(L)
);

integer i, j;

initial begin
    $monitor("A = %b, B = %b, G = %b, E = %b, L = %b", A, B, G, E, L);

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            A = i;
            B = j;
            #10; // Wait for 10 time units
        end
    end
    $finish;
end

endmodule
