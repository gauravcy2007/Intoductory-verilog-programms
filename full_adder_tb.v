`timescale 1ns / 1ps
module full_adder_tb;
reg a;
reg b;
reg Cin;
wire w1;
wire w2;
wire w3;
wire sum;
wire Cout;
full_adder uut (
.a(a),
.b(b),
.Cin(Cin),
.w1(w1),
.w2(w2),
.w3(w3),
.sum(sum),
.Cout(Cout)
);
initial begin
a=0; b=0; Cin=0; #100;
a=0; b=0; Cin=1; #100;
a=0; b=1; Cin=0; #100;
a=0; b=1; Cin=1; #100;
a=1; b=0; Cin=0; #100;
a=1; b=0; Cin=1; #100;
a=1; b=1; Cin=0; #100;
a=1; b=1; Cin=1; #100;
end
endmodule