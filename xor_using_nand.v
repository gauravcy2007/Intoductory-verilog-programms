`timescale 1ns / 1ps
module xor_using_nand
    (
        input wire a,
        input wire b,
        wire w1,
        wire w2,
        wire w3,
        output wire y
    );
nand(w1,a,b);
nand(w2,w1,a);
nand(w3,w1,b);
nand(y,w2,w3);
endmodule

