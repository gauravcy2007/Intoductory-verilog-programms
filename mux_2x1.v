module mux_2x1 (
input I0,I1,S0,
output Y);
wire W0,W1,W2;
not(W0,S0);
and(W1,W0,I0);
and(W2,S0,I1);
or(Y,W1,W2);
endmodule
