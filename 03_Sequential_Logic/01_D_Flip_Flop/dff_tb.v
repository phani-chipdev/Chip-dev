`timescale 1ns/1ps

module dff_tb;
    reg clk;
    reg d;
    wire q;

    dff uut (
        .clk(clk),
        .d(d),
        .q(q)
    );

    initial begin
        $dumpfile("dff.vcd");
        $dumpvars(0, dff_tb);
        $monitor("Time=%0t clk=%b d=%b q=%b", $time, clk, d, q);

        clk = 0;
        d = 0;
        #10;

        clk = 1; #10;  // Rising edge: q becomes 0
        d   = 1; #10;  // Clock stays high: q holds 0
        clk = 0; #10;  // Falling edge: q holds 0
        clk = 1; #10;  // Rising edge: q becomes 1

        $finish;
    end
endmodule