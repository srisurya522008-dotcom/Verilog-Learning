module cla_adder_tb;

reg [3:0] A;
reg [3:0] B;  
reg Cin;
wire [3:0] Sum;
wire Cout;

cla_adder uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

integer i, j, k;

initial begin
    $monitor("A = %b, B = %b, Cin = %b | Sum = %b, Cout = %b", A, B, Cin, Sum, Cout);

    // Test all combinations of A, B and Cin
    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin
                A = i;
                B = j;
                Cin = k;
                #10;
            end
        end
    end

    $finish;
end

endmodule
