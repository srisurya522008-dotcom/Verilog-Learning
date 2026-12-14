module mux_4to1_tb;

reg [3:0] D;
reg [1:0] S;
wire Y;

mux_4to1 uut (
    .D(D),
    .S(S),
    .Y(Y)
);

integer i, j;

initial begin
    $monitor("D = %b, S = %b, Y = %b", D, S, Y);

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 4; j = j + 1) begin
            D = i;
            S = j;
            #10; // Wait for 10 time units
        end
    end
    $finish;
end

endmodule
