`timescale 1ns / 1ps
module full_subtractor_tb;
reg a,b,Bin;
wire diff,Bout;
full_subtractor uut (
.a(a), .b(b), .Bin(Bin),
.diff(diff), .Bout(Bout)
);
initial begin
a=0; b=0; Bin=0; #100;
a=0; b=0; Bin=1; #100;
a=0; b=1; Bin=0; #100;
a=0; b=1; Bin=1; #100;
a=1; b=0; Bin=0; #100;
a=1; b=0; Bin=1; #100;
a=1; b=1; Bin=0; #100;
a=1; b=1; Bin=1; #100;
end
endmodule