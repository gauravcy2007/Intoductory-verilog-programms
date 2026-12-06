`timescale 1ns/1ps
module d_fliflop_test;
reg d,clk;
wire q;
d_flipflop uut(
.d(d),.clk(clk),.q(q));
initial begin
clk = 1'b0;
end
always begin
#10; clk = ~clk;
end
initial begin
d <= 1'b0; #15;
d <= 1'b1; #20;
d <= 1'b0; #25;
d <= 1'b1; #30;
$finish;
end
endmodule
