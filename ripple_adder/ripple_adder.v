module ripple_adder (
    input wire [3:0] a, b,
    input wire cin,
    output wire [3:0] sum,
    output wire cout
);
    wire [4:0] carry;
    assign carry[0] = cin;
    assign cout = carry[4];

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : stage
            full_adder bit_adder (
                .a(a[i]), .b(b[i]), .cin(carry[i]),
                .sum(sum[i]), .cout(carry[i+1])
            );
        end
    endgenerate
endmodule
