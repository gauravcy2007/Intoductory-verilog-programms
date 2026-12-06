`timescale 1ns / 1ps
module decoder_3x8_using_two_2x4_enable_deocder_test;
reg a,b,c;
wire y0,y1,y2,y3,y4,y5,y6,y7;
decoder_3x8_master uut (
        .a(a),
        .b(b),
        .c(c),
        .y0(y0),
        .y1(y1),
        .y2(y2),
        .y3(y3),
        .y4(y4),
        .y5(y5),
        .y6(y6),
        .y7(y7)
    );
initial begin
    a = 0; b = 0; c = 0; #100;
    a = 0; b = 0; c = 1; #100;
    a = 0; b = 1; c = 0; #100;
    a = 0; b = 1; c = 1; #100;
    a = 1; b = 0; c = 0; #100;
    a = 1; b = 0; c = 1; #100;
    a = 1; b = 1; c = 0; #100;
    a = 1; b = 1; c = 1; #100;
end
endmodule