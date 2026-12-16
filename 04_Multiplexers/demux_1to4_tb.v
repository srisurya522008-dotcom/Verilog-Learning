module demux_1to4_tb;

reg D;
reg [1:0] sel;
wire [3:0] Y;

demux_1to4 uut (
    .D(D),
    .sel(sel),
    .Y(Y)
);

integer i,j;

initial begin
    $monitor("D = %b, sel = %b, Y = %b", D, sel, Y);

    // Test all combinations of D and sel
    for (i = 0; i < 2; i = i + 1) begin
        for (j = 0; j < 4; j = j + 1) begin
            D = i;
            sel = j;
            #10;
        end
    end

    $finish;
end

endmodule
