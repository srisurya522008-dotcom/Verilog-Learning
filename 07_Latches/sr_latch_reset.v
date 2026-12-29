module sr_latch_reset (
    input reset,
    input enable,
    input S,
    input R,
    output reg Q,
    output Q_bar
);

assign Q_bar = ~Q;

always @ (*) begin
    
    if(reset)
        Q <= 1'b0;

        else if (enable) begin
            
            if(S == 1'b0 && R == 1'b1) //Reset Condition
                Q <= 1'b0;

            else if(S == 1'b1 && R == 1'b0) //Set Condition
                Q <= 1'b1;

            else if(S == 1'b0 && R == 1'b0) //Hold Condition
                Q <= Q;

            else if(S == 1'b1 && R == 1'b1) //Invalid Condition
                Q <= 1'bx;
        end
end

endmodule
