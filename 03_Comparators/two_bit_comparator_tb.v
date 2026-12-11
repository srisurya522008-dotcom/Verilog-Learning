module two_bit_comparator_tb;

reg [1:0] A;
reg [1:0] B;
wire gt;
wire eq;
wire lt;

two_bit_comparator uut (
    .A(A),
    .B(B),
    .gt(gt),
    .eq(eq),
    .lt(lt)
);

integer i, j;

initial begin
    $monitor("A = %b, B = %b, gt = %b, eq = %b, lt = %b", A, B, gt, eq, lt);

    for (i = 0; i < 4; i = i + 1) begin
        for (j = 0; j < 4; j = j + 1) begin
            A = i;
            B = j;
            #10; // Wait for 10 time units
        end
    end
    $finish;
end

endmodule
