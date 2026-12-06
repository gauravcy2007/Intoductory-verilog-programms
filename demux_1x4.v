module demux_1x4(
input d,[1:0]s,
output reg y0,y1,y2,y3);
always @(*) begin
y0=1'b0;y1=1'b0;y2=1'b0;y3=1'b0;
case(s)
2'b00 : y0 =d;
2'b01 : y1 =d;
2'b10 : y2 =d;
2'b11 : y3 =d;
default:;
endcase
end
endmodule