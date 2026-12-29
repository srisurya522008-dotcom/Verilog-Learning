module gated_sr_nand_latch_tb;

reg enable;
reg S;
reg R;
wire Q;
wire Qbar;

gated_sr_nand_latch uut(
    .enable(enable),
    .S(S),
    .R(R),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin

     $monitor("T=%0t | Enable=%b S=%b R=%b | Q=%b Qbar=%b",
             $time, enable, S, R, Q, Qbar);
    
    //Initial Values
    enable = 1;
    S = 0;
    R = 1; //Reset

    //Hold
    #10 S = 0;
    R = 0;

    //Set Condition
    #10 S = 1;
    R = 0;

    //Hold
    #10 S = 0;
    R = 0;

    //Reset Condition
    #10 S = 0;
    R = 1;

    //Hold
    #10 S = 0;
    R = 0;

    //Invalid Condition
    #10 S = 1;
    R = 1;

    //Recover to set
    #10 S = 1;
    R = 0;

    //Disable
    #10 enable = 0;
    S = 0; 
    R = 1;

    //Enable again
    #10 enable = 1;

    #10 $finish;
end

endmodule
