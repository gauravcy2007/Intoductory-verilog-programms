`timescale 1ns / 1ps
module jk_flipflop_test;
reg j,k,clk;
wire q;
jk_flipflop uut(
.j(j),.k(k),.clk(clk),.q(q));
initial begin
clk = 1'b0;
end
always begin
#10; clk = ~clk;
end
initial begin
j <= 1'b1; k <= 1'b0; #15;
j <= 1'b0; k <= 1'b1; #20;
j <= 1'b1; k <= 1'b1; #25;
j <= 1'b0; k <= 1'b0; #30;
$finish;
end
endmodule
