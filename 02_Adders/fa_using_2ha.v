module fa_using_2ha (
    input wire X,
    input wire Y,
    input wire Cin,
    output wire S, 
    output wire Cout
);
 
 wire W1;
 wire W2;
 wire W3;

 assign W1 = X ^ Y;      // First half adder sum
 assign W2 = W1 & Cin;    // Second half adder carry
 assign W3 = X & Y;      // First half adder carry
 assign S = W1 ^ Cin;      // Final sum output
 assign Cout = W2 | W3;    // Final carry output
endmodule
