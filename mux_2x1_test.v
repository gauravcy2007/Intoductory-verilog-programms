`timescale 1ns/1ps
module mux_2x1_test;
reg I0,I1,S0;
wire Y;
mux_2x1 uut (
.I0(I0),.I1(I1),.S0(S0),.Y(Y)
);
initial begin

S0 = 0; I0 = 0; I1 =0; #100;
S0 = 0; I0 = 1; I1 =0; #100;
S0 = 1; I0 = 0; I1 =0; #100;
S0 = 1; I0 = 1; I1 =0; #100;
S0 = 0; I0 = 0; I1 =1; #100;
S0 = 0; I0 = 1; I1 =1; #100;
S0 = 1; I0 = 0; I1 =1; #100;
S0 = 1; I0 = 1; I1 =1; #100;
$finish;
end
endmodule
