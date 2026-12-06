module full_adder(
    input a,
    input b,
    input Cin,
    wire w1,
    wire w2,
    wire w3,
    output sum,
    output Cout
    );
xor(w1,a,b);
xor(sum,w1,Cin);
and(w2,a,b);
and(w3,Cin,w1);
or(Cout,w2,w3);
endmodule