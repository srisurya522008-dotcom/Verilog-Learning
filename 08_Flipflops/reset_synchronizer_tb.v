module reset_synchronizer_tb;

reg clk;
reg async_reset;
wire sync_reset;

reset_synchronizer uut(
    .clk(clk),
    .async_reset(async_reset),
    .sync_reset(sync_reset)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | Clk=%b | Async_reset=%b | Stage1=%b | Sync_reset=%b", $time, clk, async_reset, uut.reset_stage1, sync_reset);

    //Assert asynchronous reset
    async_reset = 1;
    #12;

    //Deassert asynchronous reset
    async_reset = 0;
    #30;

    //Assert reset again
    #7 async_reset = 1;
    #10;

    //Deassert reset again
    async_reset = 0;
    #30;

    $finish; 
end

endmodule
