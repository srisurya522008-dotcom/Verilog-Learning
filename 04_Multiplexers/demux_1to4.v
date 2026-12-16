module demux_1to4 (
    input wire D,
    input wire [1:0] sel,
    output reg [3:0] Y
);

always @(*) begin
    Y = 4'b0000; // Default output
    case (sel)
        2'b00: Y[0] = D;
        2'b01: Y[1] = D;
        2'b10: Y[2] = D;
        2'b11: Y[3] = D;
        default: Y = 4'b0000; // Default case to avoid latches
    endcase
end

endmodule
