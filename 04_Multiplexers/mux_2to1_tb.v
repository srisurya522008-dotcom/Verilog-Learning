module mux_2to1_tb;

reg [1:0] D;
reg S;
wire Y;

mux_2to1 uut (
    .D(D),
    .S(S),
    .Y(Y)
);
 
integer i, j;

initial begin
    $monitor("D = %b, S = %b, Y = %b", D, S, Y);

    for (i = 0; i < 4; i = i + 1) begin
        for (j = 0; j < 2; j = j + 1) begin
            D = i;
            S = j;
            #10; // Wait for 10 time units
        end
    end
    $finish;
end

endmodule
