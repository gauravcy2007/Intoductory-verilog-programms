`timescale 1ns/1ps
module demux_1x2_test;
reg d,s;
wire y0,y1;
demux_1x2 uut(
.d(d),.s(s),.y0(y0),.y1(y1));
initial begin
s=1'b0;d=1'b0;#100;
s=1'b0;d=1'b1;#100;
s=1'b1;d=1'b0;#100;
s=1'b1;d=1'b1;#100;
$finish;
end
endmodule