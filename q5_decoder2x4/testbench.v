`timescale 1ns/1ps
module tb;
    reg a,b;
    wire d0,d1,d2,d3;

    decoder2x4 dut(a,b,d0,d1,d2,d3);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        a=0;b=0;#10;
        a=0;b=1;#10;
        a=1;b=0;#10;
        a=1;b=1;#10;

        $finish;
    end
endmodule
