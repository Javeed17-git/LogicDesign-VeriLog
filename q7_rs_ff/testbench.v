
`timescale 1ns/1ps
module tb;
    reg r, s;
    wire q;

    rs_ff dut(r, s, q);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        r=0; s=0; #10;  // hold
        r=0; s=1; #10;  // set
        r=0; s=0; #10;  // hold
        r=1; s=0; #10;  // reset
        r=0; s=0; #10;  // hold

        $finish;
    end
endmodule
