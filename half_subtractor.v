module half_subtractor(
    input a,
    input b,
    wire w1,
    output diff,
    output bor
    );
xor(diff,a,b);
not(w1,a);
and(bor,w1,b);
endmodule
