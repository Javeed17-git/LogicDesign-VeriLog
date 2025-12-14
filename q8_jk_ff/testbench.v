`timescale 1ns/1ps
module tb;
    reg j, k, clk;
    wire q;

    jk_ff dut(j, k, clk, q);

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        clk = 0;

        j=0; k=0; #10; // hold
        j=0; k=1; #10; // reset
        j=1; k=0; #10; // set
        j=1; k=1; #20; // toggle

        $finish;
    end
endmodule
