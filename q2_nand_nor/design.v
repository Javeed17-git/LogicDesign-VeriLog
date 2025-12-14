module nand_nor(
    input a, b,
    output y_nand, y_nor
);
    nand (y_nand, a, b);
    nor  (y_nor, a, b);
endmodule
