module rs_ff(
    input r,s,
    output reg q
);
    always @(r or s) begin
        if (r==0 && s==1) q <= 1;
        else if (r==1 && s==0) q <= 0;
    end
endmodule
