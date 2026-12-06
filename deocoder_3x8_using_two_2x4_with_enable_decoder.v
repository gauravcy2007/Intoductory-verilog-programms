module decoder_2x4_base (
    input a,b,en,
    output y0,y1,y2,y3);
assign y0 = en & ~a & ~b;
assign y1 = en & ~a & b;
assign y2 = en & a & ~b;
assign y3 = en & a & b;
endmodule
module decoder_3x8_master (
input a,b,c,
output y0,y1,y2,y3,y4,y5,y6,y7);
wire w1;
assign w1 = ~a;
decoder_2x4_base D1(
.a(b),.b(c),.en(w1),.y0(y0),.y1(y1),.y2(y2),.y3(y3));
decoder_2x4_base D2(
.a(b),.b(c),.en(a),.y0(y4),.y1(y5),.y2(y6),.y3(y7));
endmodule