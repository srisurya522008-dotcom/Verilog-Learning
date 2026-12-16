module eight_bit_comparator (
    input [7:0] A,
    input [7:0] B,
    output gt,
    output lt,
    output eq
);

wire [7:0] g;
wire [7:0] l;
wire [7:0] e;

genvar o;

generate for (o = 0; o < 8; o = o + 1) begin
    one_bit_comparator comp (
        .A(A[o]),
        .B(B[o]),
        .gt(g[o]),
        .lt(l[o]),
        .eq(e[o])
    );
    
end
endgenerate
assign gt = g[7] | (e[7] & g[6]) 
          | (e[7] & e[6] & g[5]) 
          | (e[7] & e[6] & e[5] & g[4]) 
          | (e[7] & e[6] & e[5] & e[4] & g[3]) 
          | (e[7] & e[6] & e[5] & e[4] & e[3] & g[2]) 
          | (e[7] & e[6] & e[5] & e[4] & e[3] & e[2] & g[1]) 
          | (e[7] & e[6] & e[5] & e[4] & e[3] & e[2] & e[1] & g[0]);

assign lt = l[7] | (e[7] & l[6])
          | (e[7] & e[6] & l[5])
          | (e[7] & e[6] & e[5] & l[4])
          | (e[7] & e[6] & e[5] & e[4] & l[3])
          | (e[7] & e[6] & e[5] & e[4] & e[3] & l[2])
          | (e[7] & e[6] & e[5] & e[4] & e[3] & e[2] & l[1])
          | (e[7] & e[6] & e[5] & e[4] & e[3] & e[2] & e[1] & l[0]);

assign eq = e[7] & e[6] & e[5] & e[4] & e[3] & e[2] & e[1] & e[0];

endmodule
