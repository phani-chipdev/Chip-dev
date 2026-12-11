module tb_ripple_adder;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    reg [4:0] expected;
    integer i;

    ripple_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        for (i = 0; i < 512; i = i + 1) begin
            {a, b, cin} = i[8:0];
            expected = {1'b0, a} + {1'b0, b} + cin;
            #1;
            if ({cout, sum} !== expected)
                $fatal(1, "a=%d b=%d cin=%b expected=%d got=%d", a, b, cin, expected, {cout, sum});
        end
        $display("PASS: 512 combinations");
        $finish;
    end
endmodule
