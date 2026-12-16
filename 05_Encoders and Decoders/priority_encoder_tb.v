module priority_encoder_tb;

reg [3:0] D;
wire [1:0] Y;
wire valid;

priority_encoder uut (
    .D(D),
    .Y(Y),
    .valid(valid)
);

integer i;

initial begin
    $monitor("D = %b, Y = %b | valid = %b", D, Y, valid);

    // Test all possible input combinations
    for (i = 0; i < 16; i = i + 1) begin
        D = i;
        #10;
    end

    $finish;
end

endmodule
