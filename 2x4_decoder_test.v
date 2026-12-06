`timescale 1ns / 1ps
module decoder_2x4_test;
reg a,b;
wire y0,y1,y2,y3;
decoder_2x4 uut (
        .a(a),
        .b(b),
        .y0(y0),
        .y1(y1),
        .y2(y2),
        .y3(y3)
    );
initial begin
    a = 0; b = 0; #100;
    a = 0; b = 1; #100;
    a = 1; b = 0; #100;
    a = 1; b = 1; #100;
end
endmodule
