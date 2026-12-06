`timescale 1ns / 1ps
module t_flipflop_async_reset_test;
reg t,clk,rst;
wire q;
t_flipflop_async_reset uut(
.t(t),.clk(clk),.rst(rst),.q(q)
);
initial begin
rst <= 1'b0;
clk = 1'b0;
end
always begin
#10 clk = ~clk;
end
initial begin
t <= 1'b0; #15;
t <= 1'b1; #20;
t <= 1'b0; rst <= 1'b1; #25;
t <= 1'b1; #30;
$finish;
end
endmodule
