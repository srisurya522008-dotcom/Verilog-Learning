module decoder_3to8_tb;

reg [2:0] A;
wire [7:0] Y;

decoder_3to8 uut (
    .A(A),
    .Y(Y)
);

integer i;

initial begin
    $monitor("A = %b, Y = %b", A, Y);

    for (i = 0; i < 8; i = i + 1) begin
        A = i;
        #10;
    end

    $finish;
end

endmodule
