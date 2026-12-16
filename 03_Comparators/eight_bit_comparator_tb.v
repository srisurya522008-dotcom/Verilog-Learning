module eight_bit_comparator_tb;

reg [7:0] A;
reg [7:0] B;
wire gt;
wire lt;
wire eq;

eight_bit_comparator uut (
    .A(A),
    .B(B),
    .gt(gt),
    .lt(lt),
    .eq(eq)
);

integer i, j;

initial begin
    $monitor("A = %b, B = %b | gt = %b, lt = %b, eq = %b", A, B, gt, lt, eq);

    // Test all combinations of A and B
    for (i = 0; i < 256; i = i + 1) begin
        for (j = 0; j < 256; j = j + 1) begin
            A = i;
            B = j;
            #10;
        end
    end

    $finish;
end
endmodule
