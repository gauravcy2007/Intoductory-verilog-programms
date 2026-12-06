`timescale 1ns / 1ps
module xnor_using_nand
    (
        input wire a,
        input wire b,
        wire w1,
        wire w2,
        wire w3,
        wire w4,
        output wire y
    );
nand(w1,a,b);
nand(w2,w1,a);
nand(w3,w1,b);
nand(w4,w2,w3);
nand(y,w4,w4);
endmodule

