module decoder_2to4_tb;

reg [1:0] A;
wire [3:0] Y;

decoder_2to4 uut (
    .A(A),
    .Y(Y)
);

integer i;

initial begin
    $monitor("A = %b, Y = %b", A, Y);

    for (i = 0; i < 4; i = i + 1) begin
        A = i;
        #10;
    end

    $finish;
end

endmodule
