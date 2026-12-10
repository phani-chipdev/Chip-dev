`timescale 1ns/1ps

module tb_full_adder;
    reg a, b, cin;
    wire sum, cout;
    reg [1:0] expected;
    integer i;

    full_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i[2:0];
            expected = a + b + cin;
            #1;

            if ({cout, sum} !== expected)
                $fatal(1, "FAIL: inputs=%b%b%b expected=%b got=%b%b",
                       a, b, cin, expected, cout, sum);

            $display("PASS: %b + %b + %b = %b%b", a, b, cin, cout, sum);
        end

        $display("PASS: all 8 combinations");
        $finish;
    end
endmodule