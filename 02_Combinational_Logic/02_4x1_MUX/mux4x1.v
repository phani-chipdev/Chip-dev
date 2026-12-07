module mux4x1(
    input d0,
    input d1,
    input d2,
    input d3,
    input s1,
    input s0,
    output y
);

assign y = (s1 == 0 && s0 == 0) ? d0 :
           (s1 == 0 && s0 == 1) ? d1 :
           (s1 == 1 && s0 == 0) ? d2 :
                                  d3;

endmodule