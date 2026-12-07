module example_and_gate (
    input wire a,
    input wire b,
    output wire y
);

    wire and_temp;

    assign and_temp = a & b;
    assign y = and_temp;

endmodule
