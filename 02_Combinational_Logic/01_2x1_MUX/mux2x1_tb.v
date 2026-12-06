`timescale 1ns/1ps
module mux2x1_tb;

    reg d0;
    reg d1;
    reg s;

    wire y;
    mux2x1 uut (
        .d0(d0),
        .d1(d1),
        .s(s),
        .y(y)
    );

initial begin
    $dumpfile("mux2x1.vcd");
    $dumpvars(0, mux2x1_tb);
    $monitor("Time=%0t d0=%b d1=%b s=%b y=%b",$time ,d0,d1,s,y);
    d0 = 0; d1 = 0; s = 0; #10;
    d0 = 0 ; d1 = 1; s = 0; #10;
    d0 = 0 ; d1 = 1; s = 1; #10;
    d0 = 1; d1 = 0; s = 0 ; #10;
    d0 = 1; d1 =0; s = 1; #10;

    $finish;
end
endmodule
