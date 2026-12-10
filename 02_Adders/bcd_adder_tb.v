module bcd_adder_tb;

reg [3:0] A;
reg [3:0] B;
reg cin;
wire [3:0] S;
wire cout;

bcd_adder uut (
    .a_bcd(A),
    .b_bcd(B),
    .cin(cin),
    .sum_bcd(S),
    .cout(cout)
);

integer i, j, k;

initial begin
    $monitor("A = %b, B = %b, cin = %b, S = %b, cout = %b", A, B, cin, S, cout);

    for (i = 0; i < 10; i = i + 1) begin
        for (j = 0; j < 10; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin
                A = i;
                B = j;
                cin = k;
                #10; // Wait for 10 time units
            end
        end
    end
    $finish;
end

endmodule
