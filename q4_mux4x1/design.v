module mux4x1(
    input i0,i1,i2,i3,
    input s0,s1,
    output y
);
    wire w0,w1,w2,w3;

    and(w0, ~s1, ~s0, i0);
    and(w1, ~s1,  s0, i1);
    and(w2,  s1, ~s0, i2);
    and(w3,  s1,  s0, i3);

    or(y,w0,w1,w2,w3);
endmodule
