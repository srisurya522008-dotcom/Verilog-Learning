module encoder_8to3_tb;

reg [7:0] D;
wire [2:0] Y;

encoder_8to3 uut (
    .D(D),
    .Y(Y)
);

integer i;

initial begin
    $monitor("D = %b, Y = %b", D, Y);

    for (i = 0; i < 8; i = i + 1) begin
        D = 8'b00000001 << i;
        #10;
    end

    D = 8'b00000000;
    #10;
    $finish;
end

endmodule
