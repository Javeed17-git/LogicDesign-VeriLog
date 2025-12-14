`timescale 1ns/1ps
module tb;
    reg a, b;
    wire y_and, y_or, y_not;

    dataflow_gates dut(a, b, y_and, y_or, y_not);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        a=0; b=0; #10;
        a=0; b=1; #10;
        a=1; b=0; #10;
        a=1; b=1; #10;

        $finish;
    end
endmodule
