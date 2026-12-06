module half_subtractor_1(
input a,
input b,
output diff,
output bor);
wire w1;
xor(diff,a,b);
not(w1,a);
and(bor,w1,b);
endmodule
module full_subtractor_1(
input a,
input b,
input Bin,
output diff,
output Bout
);
wire D1;
wire B1;
wire B2;
half_subtractor_1 H1(
.a(a),
.b(b),
.diff(D1),
.bor(B1));
half_subtractor_1 H2 (
.a(D1),
.b(Bin),
.diff(diff),
.bor(B2));
or(Bout,B1,B2);
endmodule