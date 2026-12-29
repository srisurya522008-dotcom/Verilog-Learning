module t_latch_reset_tb;

reg enable;
reg reset;
reg T;
wire Q;
wire Qbar;

t_latch_reset uut(
    .enable(enable),
    .reset(reset),
    .T(T),
    .Q(Q),
    .Qbar(Qbar)
    );

initial begin
    
     $monitor("T=%0t | Reset=%b Enable=%b T=%b | Q=%b Qbar=%b",$time, reset, enable, T, Q, Qbar);

     //Initial Values
     reset = 1;
     enable = 0;
     T = 0;

     //Release reset
     #10 reset = 0;

     //Give T = 1
     #10 enable = 1;
     T = 1;

     //Give T = 0
     #10 T = 0;

     //Disable and give T = 1
     #10 enable = 0;
     T = 1;

     //Enable again
     #10 enable = 1;

     //Test reset when enabled
     #10 reset = 1;

     //Release reset
     #10 reset = 0;

     //Test reset when Disabled
     #10 enable = 0;
     T = 1;
     reset = 1;

     //Release reset
     #10 reset = 0;

     #10 $finish;
end

endmodule
