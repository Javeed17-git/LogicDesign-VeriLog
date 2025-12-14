`timescale 1ns/1ps
module tb;
    reg clk;
    wire [2:0] q;

    counter dut(clk, q);

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        clk = 0;

        #100;   // let counter run

        $finish;
    end
endmodule
