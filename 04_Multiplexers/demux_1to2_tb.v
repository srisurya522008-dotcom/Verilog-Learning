module demux_1to2_tb;

reg D;
reg sel;
wire [1:0] Y;

demux_1to2 uut (
    .D(D),
    .sel(sel),
    .Y(Y)
);

integer i,j;

initial begin
    $monitor("D = %b, sel = %b, Y = %b", D, sel, Y);

    // Test all combinations of D and sel
    for (i = 0; i < 2; i = i + 1) begin
        for (j = 0; j < 2; j = j + 1) begin
            D = i;
            sel = j;
            #10;
        end
    end

    $finish;
end

endmodule
 
