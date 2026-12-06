`timescale 1ns/1ps
module demux_1x4_test;
reg d;
reg [1:0]s;
wire y0,y1,y2,y3;
demux_1x4 uut (
.d(d),.s(s),.y0(y0),.y1(y1),.y2(y2),.y3(y3));
initial begin
d = 1'b0;
s = 2'b00; #100;
s = 2'b01; #100;
s = 2'b10; #100;
s = 2'b11; #100; 
d = 1'b1;
s = 2'b00; #100;
s = 2'b01; #100;
s = 2'b10; #100;
s = 2'b11; #100;
$finish;
end
endmodule