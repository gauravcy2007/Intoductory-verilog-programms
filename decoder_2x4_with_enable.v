module decoder_2x4_with_enable (
    input a,b,en,
    output y0,y1,y2,y3);
wire w0,w1;
not(w0,a);
not(w1,b);
and(y0,en,w0,w1);
and(y1,en,w0,b);
and(y2,en,a,w1);
and(y3,en,a,b);
endmodule