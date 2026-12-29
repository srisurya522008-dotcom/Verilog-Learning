module d_latch_reset_tb;

reg enable;
reg reset;
reg D;
wire Q;
wire Qbar;

d_latch_reset uut(
    .enable(enable),
    .reset(reset),
    .D(D),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin
    
     $monitor("T=%0t | Reset=%b Enable=%b D=%b | Q=%b Qbar=%b",$time, reset, enable, D, Q, Qbar);

     //Initial Values
     reset = 1;
     enable = 0;
     D = 0;

     //Release Reset
     #10 reset = 0;

     //Give D = 1
     #10 enable = 1;
     D = 1;

     //Give D = 0
     #10 D = 0;

     //Disable and give D
     #10 enable = 0;
     D = 1;

     //Enable again
     #10 enable = 1;

     //Test reset when enabled
     #10 reset = 1;

     //Release reset
     #10 reset = 0;

     //Test reset when Disabled
     #10 enable = 0;
     D = 1;
     reset = 1;

     //Release reset
     #10 reset = 0;

     #10 $finish;
end

endmodule
