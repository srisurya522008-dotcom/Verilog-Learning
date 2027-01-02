module t_flipflop_async(
    input clk,
    input reset,
    input T,
    output reg Q,
    output Qbar
);

assign Qbar = ~Q;

always @(posedge clk or posedge reset) begin
    if(reset)
        Q <= 1'b0;

    else begin
        case(T)
            1'b0: Q <= Q;
            1'b1: Q <= ~Q;
        endcase
    end
end

endmodule
