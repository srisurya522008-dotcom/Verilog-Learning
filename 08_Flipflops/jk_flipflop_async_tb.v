module jk_flipflop_async_tb;

reg clk;
reg reset;
reg J;
reg K;
wire Q;
wire Qbar;

jk_flipflop_async uut(
    .clk(clk),
    .reset(reset),
    .J(J),
    .K(K),
    .Q(Q),
    .Qbar(Qbar)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("T=%0t | CLK=%b Reset=%b J=%b K=%b | Q=%b Qbar=%b",$time, clk, reset, J, K, Q, Qbar);

    //Initial values
    reset = 1;
    J = 0;
    K = 0;

    //Release reset
    #10 reset = 0;

    //Set
    #10 J = 1;
    K = 0;

    //Hold
    #10 J = 0;
    K = 0;

    //Reset
    #10 J = 0;
    K = 1;

    //Set again
    #10 J = 1;
    K = 0;

    //Set Asynchronous reset
    #3 reset = 1;

    //Release reset
    #10 reset = 0;

    //Set again
    #10 J = 1;
    K = 0;

    //Toggle
    #10 J = 1;
    K = 1;

    #10 $finish;
end

endmodule
