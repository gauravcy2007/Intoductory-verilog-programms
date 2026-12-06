`timescale 1ns / 1ps
module half_subtractor_tb;
reg a;
reg b;
wire w1;
wire diff;
wire bor;
half_subtractor uut (
.a(a),
.b(b),
.w1(w1),
.diff(diff),
.bor(bor)
);
initial begin
a=0; b=0; #100;
a=0; b=1; #100;
a=1; b=0; #100;
a=1; b=1; #100;
end
endmodule

