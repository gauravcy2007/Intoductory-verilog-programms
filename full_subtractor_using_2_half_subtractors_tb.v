`timescale 1ns / 1ps
module full_subtractor_tb_1;
reg a,b,Bin;
wire diff,Bout;
full_subtractor_1 uut(
.a(a),
.b(b),
.Bin(Bin),
.diff(diff),
.Bout(Bout));
initial begin
        a = 0; b = 0; Bin = 0; #100;
        a = 0; b = 0; Bin = 1; #100;
        a = 0; b = 1; Bin = 0; #100;
        a = 0; b = 1; Bin = 1; #100;
        a = 1; b = 0; Bin = 0; #100;
        a = 1; b = 0; Bin = 1; #100;
        a = 1; b = 1; Bin = 0; #100;
        a = 1; b = 1; Bin = 1; #100;
end
endmodule