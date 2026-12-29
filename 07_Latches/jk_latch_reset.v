module jk_latch_reset(
    input enable,
    input reset,
    input J,
    input K,
    output reg Q,
    output Qbar
);

assign Qbar = ~Q;

always @(*) begin
    
    if(reset)
        Q = 1'b0;

    else if(enable) begin
        case({J,K})
            2'b00: Q = Q; //Hold Condition
            2'b10: Q = 1'b1; //Set Condition
            2'b01: Q = 1'b0; //Reset Condition
            2'b11: Q = ~Q; //Toggle Condition
        endcase
    end
end

endmodule
