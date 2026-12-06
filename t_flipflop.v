module t_flipflop(
input t,clk,
output reg q = 1'b0);
always @(posedge clk) begin
if (t==1'b1) begin
q <= ~q; end
end
endmodule