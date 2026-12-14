module mux_2to1 (
    input [1:0]D,
    input S,
    output reg Y
);

always @(*) begin
    if (S == 1'b0)
        Y = D[0];
    else
        Y = D[1];
end

endmodule
