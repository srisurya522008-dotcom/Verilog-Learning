module demux_1to2 (
    input wire D,
    input wire sel,
    output reg [1:0] Y
);

always @(*) begin
    Y = 2'b00; // Default output
    case (sel)
        1'b0: Y[0] = D;
        1'b1: Y[1] = D;
        default: Y = 2'b00; // Default case to avoid latches
    endcase
end

endmodule
