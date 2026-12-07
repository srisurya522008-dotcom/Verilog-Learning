module fa_using_2ha_tb;

reg X=0;
reg Y=0;
reg Cin=0;

wire S;
wire Cout;

fa_using_2ha uut (
    .X(X),
    .Y(Y),
    .Cin(Cin),
    .S(S),
    .Cout(Cout)
);

initial begin
      $monitor("X=%b Y=%b Cin=%b Sum=%b Cout=%b", X, Y, Cin, S, Cout);
    X = 1'b0; Y = 1'b0; Cin = 1'b0; #10;
    X = 1'b0; Y = 1'b0; Cin = 1'b1; #10;
    X = 1'b0; Y = 1'b1; Cin = 1'b0; #10;
    X = 1'b0; Y = 1'b1; Cin = 1'b1; #10;
    X = 1'b1; Y = 1'b0; Cin = 1'b0; #10;
    X = 1'b1; Y = 1'b0; Cin = 1'b1; #10;
    X = 1'b1; Y = 1'b1; Cin = 1'b0; #10;
    X = 1'b1; Y = 1'b1; Cin = 1'b1; #10;
    $finish;
end
endmodule
