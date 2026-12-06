`timescale 1ns / 1ps
module and_using_nand
    (
        input wire a,
        input wire b,
        wire w1,
        output wire y
    );
nand(w1,a,b);
nand(y,w1,w1);
endmodule
