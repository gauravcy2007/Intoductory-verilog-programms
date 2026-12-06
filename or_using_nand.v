`timescale 1ns / 1ps
module or_using_nand
    (
        input wire a,
        input wire b,
        wire w1,
        wire w2,
        output wire y
    );
nand(w1,a,a);
nand(w2,b,b);
nand(y,w1,w2);
endmodule

