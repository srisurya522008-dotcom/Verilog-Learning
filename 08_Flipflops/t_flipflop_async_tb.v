module t_flipflop_async_tb;

reg clk;
reg reset;
reg T;
wire Q;
wire Qbar;

t_flipflop_async uut(
    .clk(clk),
    .reset(reset),
    .T(T),
    .Q(Q),
    .Qbar(Qbar)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("T=%0t | CLK=%b Reset=%b T=%b | Q=%b Qbar=%b",
             $time, clk, reset, T, Q, Qbar);

    // Initial values
    reset = 1;
    T = 0;

    // Release reset
    #10 reset = 0;

    // Hold
    #10 T = 0;

    // Toggle
    #10 T = 1;

    // Hold
    #10 T = 0;

    // Toggle again
    #10 T = 1;

    // Asynchronous reset between clock edges
    #3 reset = 1;

    // Release reset
    #10 reset = 0;

    // Toggle
    #10 T = 1;

    // Toggle again
    #10 T = 1;

    #10 $finish;
end

endmodule
