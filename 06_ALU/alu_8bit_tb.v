
module alu_8bit_tb;

reg [7:0] A;
reg [7:0] B;
reg [3:0] Sel;

wire [7:0] Result;
wire Z, C, Borrow, V, S;

alu_8bit uut (
    .A(A),
    .B(B),
    .Sel(Sel),
    .Result(Result),
    .Z(Z),
    .C(C),
    .Borrow(Borrow),
    .V(V),
    .S(S)
);

integer i, j, k;

initial begin

    $monitor("A=%d | B=%d | Sel=%b | Result=%d | Z=%b C=%b Borrow=%b V=%b S=%b",
              A, B, Sel, Result, Z, C, Borrow, V, S);

    for (i = 0; i < 256; i = i + 1) begin
        A = i;

        for (j = 0; j < 256; j = j + 1) begin
            B = j;

            for (k = 0; k < 16; k = k + 1) begin
                Sel = k;
                #10;
            end
        end
    end

    $finish;

end

endmodule
