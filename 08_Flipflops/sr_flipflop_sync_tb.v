module sr_flipflop_sync_tb;

reg clk;
reg reset;
reg S;
reg R;
wire Q;
wire Qbar;

sr_flipflop_sync uut(
    .clk(clk),
    .reset(reset),
    .S(S),
    .R(R),
    .Q(Q),
    .Qbar(Qbar)
);

//Clock Generation
initial clk = 0;
always #5 clk = ~clk;

initial begin

    $monitor("T=%0t | CLK=%b Reset=%b S=%b R=%b | Q=%b Qbar=%b",$time, clk, reset, S, R, Q, Qbar);

    //Initial values
    reset = 1;
    S = 0;
    R = 0;

    //Release reset
    #10 reset = 0;

    //Set
    #10 S = 1;
    R = 0;

    //Hold
    #10 S = 0;
    R = 0;

    //Reset
    #10 S = 0;
    R = 1;

    //Set again
    #10 S = 1;
    R = 0;

    //Asserting Synchronous Reset
    #3 reset = 1;

    //Release reset
    #10 reset = 0;

    //Invalid Condition
    #10 S = 1;
    R = 1;

    #10 $finish;
end

endmodule
