module sr_latch_reset_tb;

reg reset;
reg enable;
reg S;
reg R;
wire Q;
wire Q_bar;

sr_latch_reset uut(
    .reset(reset),
    .enable(enable),
    .S(S),
    .R(R),
    .Q(Q),
    .Q_bar(Q_bar)
);

initial begin
    $monitor("T=%0t | Reset=%b Enable=%b S=%b R=%b | Q=%b Q_bar=%b",$time, reset, enable, S, R, Q, Q_bar);

    //Initial Condition
    reset = 1;
    enable = 0;
    S = 0;
    R = 0;

    //Release Reset
    #10 reset = 0;

    //Set Condition
    #10 enable = 1;
    S = 1;
    R = 0;

    //Hold Condition
    #10 S = 0;
    R = 0;

    //Reset condition
    #10 S = 0;
    R = 1;
    
    //Set again
    #10 S = 1;
    R = 0;

    //Invalid Condition
    #10 S = 1;
    R = 1;

    //Recover to set condition
    #10 S = 1;
    R = 0;

    //Enable Test
    #10 enable = 0;
    S = 0;
    R = 1;

    //Reset when enable is LOW
    #10 reset = 1;

    //Release reset
    #10 reset = 0;

    #10 $finish;

end

endmodule
