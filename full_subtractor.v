module full_subtractor(
input a,
input b,
input Bin,
output diff,
output Bout
);
wire w1;
wire w2;
wire w3;
wire w4;
wire w5;
xor(w1,a,b);
xor(diff,w1,Bin);
not(w2,a);
and(w3,w2,b);
not(w4,w1);
and(w5,Bin,w4);
or(Bout,w3,w5);
endmodule