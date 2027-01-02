module d_flipflop_sync_tb;

reg clk;
reg reset;
reg D;
wire Q;
wire Qbar;

d_flipflop_sync uut(
    .clk(clk),
    .reset(reset),
    .D(D),
    .Q(Q),
    .Qbar(Qbar)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("Time = %t | clk = %b, Reset = %b, D = %b | Q = %b, Qbar = %b", $time, clk, reset, D, Q, Qbar);

    //Initial values
    reset = 1;
    D = 0;

    //Release reset
    #10 reset = 0;

    //Give D = 1
    #10 D = 1;

    //Give D = 0
    #10 D = 0;

    //Testing synchronous reset
    #2 reset = 1;

    //Release reset
    #10 reset = 0;

    #10 $finish;
end

endmodule
