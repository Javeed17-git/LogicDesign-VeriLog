module and_or_not(
    input a, b,
    output y_and, y_or, y_not
);
    and (y_and, a, b);
    or  (y_or, a, b);
    not (y_not, a);
endmodule
