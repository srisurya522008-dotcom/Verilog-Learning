module half_adder_tb;
reg X=0;
reg Y=0;
wire S;
wire C;

half_adder uut (
    .a(X),
    .b(Y),
    .sum(S),
    .carry(C)
);

initial begin
      $monitor("X=%b Y=%b Sum=%b Carry=%b", X, Y, S, C);
    X = 1'b0; Y = 1'b0; #10;
    X = 1'b0; Y = 1'b1; #10;
    X = 1'b1; Y = 1'b0; #10;
    X = 1'b1; Y = 1'b1; #10;  
    $finish;
end
endmodule
