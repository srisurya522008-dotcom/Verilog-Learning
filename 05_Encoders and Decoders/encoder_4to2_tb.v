module encoder_4to2_tb;

reg [3:0] D;
wire [1:0] Y;

encoder_4to2 uut (
    .D(D),
    .Y(Y)
);

integer i;

initial begin
    $monitor("D = %b, Y = %b", D, Y);

    for (i = 0; i < 4; i = i + 1) begin
        D = 4'b0001 << i;
        #10; // Wait for 10 time units
    end
    $finish;
end

endmodule
