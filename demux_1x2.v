module demux_1x2(
input d,s,
output reg y0,y1
);
always @(*) begin
y0 = 1'b0;
y1 = 1'b0;
if (s == 1'b0) begin
    y0 = d; end
else begin
    y1 = d; end
end
endmodule