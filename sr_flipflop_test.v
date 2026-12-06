`timescale 1ns / 1ps
module sr_flipflop_test;
reg s,r,clk;
wire q;
sr_flipflop uut(
.s(s),.r(r),.clk(clk),.q(q));
initial begin
clk = 1'b0;
end
always begin
#10; clk = ~clk;
end
initial begin
s <= 1'b1; r <= 1'b0; #15;
s <= 1'b0; r <= 1'b1; #20;
s <= 1'b0; r <= 1'b0; #25;
$finish;
end
endmodule
