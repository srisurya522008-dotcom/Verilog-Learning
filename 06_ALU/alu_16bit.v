module alu_16bit #(
    parameter WIDTH = 16
)(
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input [4:0] Sel,
    output reg [WIDTH-1:0] Result,
    output reg Z, C, Borrow, V, S, P
);

reg [WIDTH:0] Temp; // Temporary variable for calculations
reg [(2*WIDTH)-1:0] Product; // Temporary variable for multiplication
reg [(2*WIDTH)-1:0] Rotated; // Temporary variable for rotation

always @(*) begin
    // Default Values
    Result = 0;
    Temp = 0;
    Product = 0;
    Rotated = 0;
    Z = 0;
    C = 0;
    Borrow = 0;
    V = 0;
    S = 0;
    P = 0;

    case(Sel)

        5'b00000: begin //Addition
            Temp = {1'b0, A} + {1'b0, B};
            Result = Temp[WIDTH-1:0];
            C = Temp[WIDTH]; // Carry out
            V = (~(A[WIDTH-1] ^ B[WIDTH-1])) & (A[WIDTH-1] ^ Result[WIDTH-1]); // Overflow detection
        end

        5'b00001: begin //Subtraction
            Result = A - B;
            Borrow = (A < B); // Borrow detection
            V = (A[WIDTH-1] ^ B[WIDTH-1]) & (A[WIDTH-1] ^ Result[WIDTH-1]); // Overflow detection
        end

        5'b00010: begin //Increment
            Temp = {1'b0, A} + 1;
            Result = Temp[WIDTH-1:0];
            C = Temp[WIDTH]; // Carry out
            V = (~(A[WIDTH-1]) & Result[WIDTH-1]); // Overflow detection
        end

        5'b00011: begin //Decrement
            Result = A - 1'b1;
            Borrow = (A == 0); // Borrow detection
            V = (A[WIDTH-1] & ~Result[WIDTH-1]); // Overflow detection
        end

        5'b00100: begin //Multiplication
            Product = A * B;
            Result = Product[WIDTH-1:0];
            C = |Product[(2*WIDTH)-1:WIDTH]; // Carry out if upper bits are non-zero
        end

        5'b00101: begin //Division
            if(B != 0)
                Result = A / B;
            else begin
                Result = 0; // Handle division by zero
                C = 1; // Indicate division by zero
            end
        end

        5'b00110: begin //Modulus
            if(B != 0)
                Result = A % B;
            else begin
                Result = 0; // Handle modulus by zero
                C = 1; // Indicate modulus by zero
            end
        end

        5'b00111: begin //Bitwise AND
            Result = A & B;
        end

        5'b01000: begin //Bitwise OR
            Result = A | B;
        end

        5'b01001: begin //Bitwise XOR
            Result = A ^ B;
        end

        5'b01010: begin //Bitwise NAND
            Result = ~(A & B);
        end

        5'b01011: begin //Bitwise NOR
            Result = ~(A | B);
        end

        5'b01100: begin //Bitwise XNOR
            Result = ~(A ^ B);
        end

        5'b01101: begin //Bitwise NOT
            Result = ~A;
        end

        5'b01110: begin //Logical Shift Left
            Result = A << B[3:0]; // Shift left by lower 4 bits of B
            if (B[3:0] != 0)
                C = A[WIDTH - B[3:0]];
            else
                C = 0;
       end

        5'b01111: begin //Logical Shift Right
            Result = A >> B[3:0]; // Shift right by lower 4 bits of B
            if (B[3:0] != 0)
                C = A[B[3:0] - 1'b1];
            else
                C = 0;
        end

        5'b10000: begin //Arithmetic Shift Right
            Result = $signed(A) >>> B[3:0]; // Arithmetic shift right by lower 4 bits of B
            if (B[3:0] != 0)
                C = A[B[3:0] - 1'b1];
            else
                C = 0;
        end

        5'b10001: begin //Rotate Left
            Rotated = {A, A} << B[3:0];
            Result = Rotated[2*WIDTH-1:WIDTH];
        end

        5'b10010: begin //Rotate Right
            Rotated = {A, A} >> B[3:0];
            Result = Rotated[WIDTH-1:0];
        end

        5'b10011: begin //Greater Than
            Result = (A > B) ? 1 : 0;
        end

        5'b10100: begin //Less Than
            Result = (A < B) ? 1 : 0;
        end

        5'b10101: begin //Equal
            Result = (A == B) ? 1 : 0;
        end

        5'b10110: begin //Left Shift by 1
            Result = A << 1;
            C = A[WIDTH-1]; // Carry out is the last bit shifted out
        end

        5'b10111: begin //Right Shift by 1
            Result = A >> 1;
            C = A[0]; // Carry out is the last bit shifted out
        end

        5'b11000: begin //Signed Multiply
            Product = $signed(A) * $signed(B);
            Result = Product[WIDTH-1:0];
            V = (Product[(2*WIDTH)-1:WIDTH] != {WIDTH{Product[WIDTH-1]}}); // Overflow if upper bits are non-zero
            C = 0; // Carry out if upper bits are non-zero
        end

        5'b11001: begin //Signed Divide
            if (B != 0) begin
        Result = $signed(A) / $signed(B);

        // Signed division overflow: minimum value / -1
          if ((A == {1'b1, {(WIDTH-1){1'b0}}}) &&
            (B == {WIDTH{1'b1}}))
            V = 1;
          end
          else begin
          Result = 0;
          C = 1;  // Division by zero
          end
        end

        5'b11010: begin //Signed Modulus
            if(B != 0)
                Result = $signed(A) % $signed(B);
            else begin
                Result = 0; // Handle modulus by zero
                C = 1; // Indicate modulus by zero
            end
        end

        5'b11011: begin //Signed Greater Than
            Result = ($signed(A) > $signed(B)) ? 1 : 0;
        end

        5'b11100: begin //Signed Less Than
            Result = ($signed(A) < $signed(B)) ? 1 : 0;
        end

        5'b11101: begin //Signed Equal
            Result = ($signed(A) == $signed(B)) ? 1 : 0;
        end

        default: begin
            Result = 0;
        end

    endcase

    // Set flags
    Z = (Result == 0);
    S = Result[WIDTH-1]; // Sign flag
    P = ~^Result; // Parity flag (1 if even number of 1's, 0 if odd)
end 

endmodule
