module decoder_2x4 (
    input a,b,
    output y0,y1,y2,y3);
wire w0,w1;
not(w0,a);
not(w1,b);
and(y0,w0,w1);
and(y1,w0,b);
and(y2,a,w1);
and(y3,a,b);
endmodule