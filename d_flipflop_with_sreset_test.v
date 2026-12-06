`timescale 1ns/1ps
module d_fliflop_with_reset_test;
reg d,clk,rst;
wire q;
d_flipflop_with_sreset uut(
.d(d),.clk(clk),.q(q),.rst(rst));
initial begin
clk = 1'b0;
rst <= 1'b0;
end
always begin
#10; clk = ~clk;
end
initial begin
d <= 1'b0; #15;
d <= 1'b1; #20;
d <= 1'b0; rst <= 1'b1; #25;
d <= 1'b1; #30;
$finish;
end
endmodule
