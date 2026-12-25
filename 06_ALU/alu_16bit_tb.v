module alu_16bit_tb;

reg [15:0] A, B;
reg [4:0] Sel;

wire [15:0] Result;
wire Z, C, Borrow, V, S, P;

integer i;

alu_16bit uut (
    .A(A),
    .B(B),
    .Sel(Sel),
    .Result(Result),
    .Z(Z),
    .C(C),
    .Borrow(Borrow),
    .V(V),
    .S(S),
    .P(P)
);

initial begin

    A = 16'h000A;
    B = 16'h0003;

    $display("16-BIT ALU FUNCTIONAL TEST");
    $display("------------------------------------------------");

    $monitor(
        "Sel=%b | A=%h B=%h | Result=%h | Z=%b C=%b Borrow=%b V=%b S=%b P=%b",
        Sel, A, B, Result, Z, C, Borrow, V, S, P
    );

    for (i = 0; i < 30; i = i + 1) begin
        Sel = i;
        #10;
    end

    $display("------------------------------------------------");
    $display("Functional testing completed!");

    $finish;

end

endmodule
