module sr_flipflop_async_tb;

reg clk;
reg reset;
reg S;
reg R;

wire Q;
wire Qbar;

sr_flipflop_async uut (
    .clk(clk),
    .reset(reset),
    .S(S),
    .R(R),
    .Q(Q),
    .Qbar(Qbar)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

// Input stimulus
initial begin
    $monitor("T=%0t | CLK=%b Reset=%b S=%b R=%b | Q=%b Qbar=%b",
             $time, clk, reset, S, R, Q, Qbar);

    // Initial values
    reset = 1;
    S = 0;
    R = 0;

    // Release reset
    #10 reset = 0;

    // Set
    #10 S = 1; R = 0;

    // Hold
    #10 S = 0; R = 0;

    // Reset using SR inputs
    #10 S = 0; R = 1;

    // Set again
    #10 S = 1; R = 0;

    // Assert asynchronous reset between clock edges
    #3 reset = 1;

    // Release reset
    #10 reset = 0;

    // Set again
    #10 S = 1; R = 0;

    // Invalid condition
    #10 S = 1; R = 1;

    #10 $finish;
end

endmodule
