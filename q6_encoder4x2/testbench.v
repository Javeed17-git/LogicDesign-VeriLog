`timescale 1ns/1ps
module tb;
    reg d0,d1,d2,d3;
    wire y1,y0;

    encoder4x2 dut(d0,d1,d2,d3,y1,y0);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        d0=1;d1=0;d2=0;d3=0;#10;
        d0=0;d1=1;d2=0;d3=0;#10;
        d0=0;d1=0;d2=1;d3=0;#10;
        d0=0;d1=0;d2=0;d3=1;#10;

        $finish;
    end
endmodule
