module reset_synchronizer(
    input clk,
    input async_reset,
    output reg sync_reset
);

reg reset_stage1;

always@(posedge clk or posedge async_reset) begin
    if(async_reset)begin
        reset_stage1 <= 1'b1;
        sync_reset <= 1'b1;
    end
    else begin
        reset_stage1 <= 1'b0;
        sync_reset <= reset_stage1;
    end
end

endmodule 
