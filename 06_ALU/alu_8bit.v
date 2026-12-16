module alu_8bit (
    input [7:0] A,
    input [7:0] B,
    input [3:0] Sel,
    output reg [7:0] Result,
    output reg Z,
    output reg C,
    output reg Borrow,
    output reg V,
    output reg S
);

reg [8:0] temp; // Temporary result for addition/subtraction
reg [15: 0] Product; // Temporary result for multiplication

always @(*) begin
    // Default values
    Result = 8'b00000000;
    temp = 9'b000000000;

    Z = 1'b0;
    C = 1'b0;
    Borrow = 1'b0;
    V = 1'b0;
    S = 1'b0;

    case(Sel)

    4'b0000: begin // Addition
        temp = {1'b0, A} + {1'b0, B}; // 9-bit addition to capture carry
        Result = temp[7:0];
        C = temp[8]; // Carry out
        V = (~(A[7] ^ B[7])) & (Result[7] ^ A[7]); // Overflow detection
    end

    4'b0001: begin // Subtraction
        Result = A - B;
        Borrow = (A < B); // Borrow detection
        V = (A[7] ^ B[7]) & (Result[7] ^ A[7]); // Overflow detection
    end

    4'b0010: begin // Increment 
        temp = {1'b0, A} + 9'b000000001; // Increment A
        Result = temp[7:0];
        C = temp[8]; // Carry out
    end

    4'b0011: begin // Decrement
        Result = A - 8'b00000001; // Decrement A
        Borrow = (A == 8'b00000000); // Borrow detection
    end

    4'b0100: begin // Multiplication
        Product = A * B; // 16-bit multiplication
        Result = Product[7:0]; // Lower 8 bits of the product
        C = |Product[15:8]; // Carry if upper 8 bits are non-zero
    end

    4'b0101: begin // Division
        if (B != 8'b00000000) begin
            Result = A / B; // Division
            C = 1'b0; // No carry for division
        end else begin
            Result = 8'b00000000; // Division by zero case
            C = 1'b1; // Indicate error with carry
        end
    end

    4'b0110: begin // Modulus
        if (B != 8'b00000000) begin
            Result = A % B; // Modulus
            C = 1'b0; // No carry for modulus
        end else begin
            Result = 8'b00000000; // Modulus by zero case
            C = 1'b1; // Indicate error with carry
        end
    end

    4'b0111: begin // Bitwise AND
        Result = A & B;
    end

    4'b1000: begin // Bitwise OR
        Result = A | B;
    end

    4'b1001: begin // Bitwise XOR
        Result = A ^ B;
    end

    4'b1010: begin // Bitwise NAND
        Result = ~(A & B);
    end

    4'b1011: begin // Bitwise NOR
        Result = ~(A | B);
    end

    4'b1100: begin // Bitwise XNOR
        Result = ~(A ^ B);
    end

    4'b1101: begin // Bitwise NOT
        Result = ~A;
    end

    4'b1110: begin // Left Shift
        Result = A << B[2:0]; // Shift A left by B[2:0] positions
    end

    4'b1111: begin // Right Shift
        Result = A >> B[2:0]; // Shift A right by B[2:0] positions
    end

    default: begin
        Result = 8'b00000000; // Default case
    end

endcase

    // Set Zero flag
    Z = (Result == 8'b00000000) ? 1'b1 : 1'b0;

    // Set Sign flag
    S = Result[7]; // Sign bit is the MSB

end

endmodule
