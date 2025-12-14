`timescale 1ns/1ps
module tb;
    reg i0,i1,i2,i3,s0,s1;
    wire y;

    mux4x1 dut(i0,i1,i2,i3,s0,s1,y);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        i0=1;i1=0;i2=1;i3=0;
        s1=0;s0=0;#10;
        s1=0;s0=1;#10;
        s1=1;s0=0;#10;
        s1=1;s0=1;#10;

        $finish;
    end
endmodule
