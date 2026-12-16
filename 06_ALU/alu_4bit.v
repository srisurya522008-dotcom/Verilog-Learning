module alu_4bit (
    input [3:0] A,
    input [3:0] B,
    input [2:0] Sel,
    output reg [3:0] Result
);

always @(*) begin
    case (Sel)
        3'b000: Result = A + B; // Addition
        3'b001: Result = A - B; // Subtraction
        3'b010: Result = A & B; // Bitwise AND
        3'b011: Result = A | B; // Bitwise OR
        3'b100: Result = A ^ B; // Bitwise XOR
        3'b101: Result = ~A;    // Bitwise NOT of A
        3'b110: Result = A + 1'b1; // Increment A
        3'b111: Result = A - 1'b1; // Decrement A
        default: Result = 4'b0000; // Default case
    endcase
end

endmodule
