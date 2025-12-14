module counter(
    input clk,
    output reg [2:0] q
);
    always @(posedge clk)
        q <= q + 1;
endmodule
