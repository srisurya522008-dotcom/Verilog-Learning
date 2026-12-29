module gated_sr_nor_latch_tb;

reg enable;
reg S;
reg R;
wire Q;
wire Q_bar;

gated_sr_nor_latch uut (
    .enable(enable),
    .S(S),
    .R(R),
    .Q(Q),
    .Q_bar(Q_bar)
);

initial begin

    $monitor("T=%0t | Enable=%b S=%b R=%b | Q=%b Q_bar=%b",
             $time, enable, S, R, Q, Q_bar);

    // Initial Values
    enable = 1;
    S = 0;
    R = 1; // Reset

    // Hold
    #10 S = 0;
         R = 0;

    // Set Condition
    #10 S = 1;
         R = 0;

    // Hold
    #10 S = 0;
         R = 0;

    // Reset Condition
    #10 S = 0;
         R = 1;

    // Hold
    #10 S = 0;
         R = 0;

    // Invalid Condition
    #10 S = 1;
         R = 1;

    // Recover to Set
    #10 S = 1;
         R = 0;

    // Disable
    #10 enable = 0;
         S = 0;
         R = 1;

    // Enable Again
    #10 enable = 1;

    #10 $finish;
end

endmodule
