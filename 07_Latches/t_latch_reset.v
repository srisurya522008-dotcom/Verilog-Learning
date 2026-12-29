module t_latch_reset(
    input enable,
    input reset,
    input T,
    output reg Q,
    output Qbar
);

assign Qbar = ~Q;

always @(*) begin
    
    if(reset)
        Q = 1'b0;

    else if(enable) begin
        if(T == 1'b0) //Hold Condition
            Q = Q;
        else          //Toggle Condition
            Q = ~Q;
    end
end

endmodule
