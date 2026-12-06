`timescale 1ns / 1ps
module decoder_2x4_with_enable_test;
reg a,b,en;
wire y0,y1,y2,y3;
decoder_2x4_with_enable uut (
        .a(a),
        .b(b),
        .en(en),
        .y0(y0),
        .y1(y1),
        .y2(y2),
        .y3(y3)
    );
initial begin
    a = 0; b = 0; en = 0; #100;
    a = 0; b = 1; en = 0; #100;
    a = 1; b = 0; en = 0; #100;
    a = 1; b = 1; en = 0; #100;
    a = 0; b = 0; en = 1; #100;
    a = 0; b = 1; en = 1; #100;
    a = 1; b = 0; en = 1; #100;
    a = 1; b = 1; en = 1; #100;
end
endmodule
