module jk_latch_reset_tb;

reg enable;
reg reset;
reg J;
reg K;
wire Q;
wire Qbar;

jk_latch_reset uut(
    .enable(enable),
    .reset(reset),
    .J(J),
    .K(K),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin

     $monitor("T=%0t | Reset=%b Enable=%b J=%b K=%b | Q=%b Qbar=%b",$time, reset, enable, J, K, Q, Qbar);

     //Initial Values
     reset = 1;
     enable = 0;
     J = 0;
     K = 0;

     //Release reset
     #10 reset = 0;

     //Set Condition
     #10 enable = 1;
     J = 1;
     K = 0;

     //Hold Condition
     #10 J = 0;
     K = 0;

     //Reset Condition
     #10 J = 0;
     K = 1;

     //Set Again
     #10 J = 1;
     K = 0;

     //Toggle Condition
     #10 J = 1;
     K = 1;

     //Recover to Set Condition
     #10 J = 1;
     K = 0;

     //Enable Test
     #10 enable = 0;
     J = 0;
     K = 1;

     //Reset when enable is LOW
     #10 reset = 1;

     //Release Reset
     #10 reset = 0;

     #10 $finish;
end

endmodule
