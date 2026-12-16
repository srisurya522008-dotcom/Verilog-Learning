module alu_4bit_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] Sel;
wire [3:0] Result;

alu_4bit uut (
    .A(A),
    .B(B),
    .Sel(Sel),
    .Result(Result)
);

integer i, j, k;

initial begin
    $monitor("A = %b, B = %b, Sel = %b | Result = %b", A, B, Sel, Result);

    // Test all 8 operations with all combinations of A and B

    for (i = 0; i < 16; i = i + 1) begin
        A = i;
        for (j = 0; j < 16; j = j + 1) begin
            B = j;
            for (k = 0; k < 8; k = k + 1) begin
                Sel = k;
                #10;
            end
        end
    end
    $finish;
end

endmodule
