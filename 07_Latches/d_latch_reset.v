module d_latch_reset (
    input enable,
    input reset,
    input D,
    output reg Q,
    output Qbar
);

assign Qbar = ~Q;

always @(*) begin 
    if(reset)
        Q = 1'b0;

    else if(enable) //Assign
        Q = D;

    else if(!enable) //Hold Condition
        Q = Q;
end

endmodule
