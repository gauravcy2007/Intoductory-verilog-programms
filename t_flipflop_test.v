`timescale 1ns/1ps
module t_flipflop_test;
reg t,clk;
wire q;
t_flipflop uut(
.t(t),.clk(clk),.q(q));
initial begin
clk = 1'b0;
end
always begin
#10 clk = ~clk;
end
initial begin
t <= 1'b0; #15;
t <= 1'b1; #20;
t <= 1'b0; #25;
t <= 1'b1; #30;
$finish;
end
endmodule