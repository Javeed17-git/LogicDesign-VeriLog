module and_or_logic(
    input a, b, c,
    output y
);
    wire w1;
    and (w1, a, b);
    or  (y, w1, c);
endmodule
