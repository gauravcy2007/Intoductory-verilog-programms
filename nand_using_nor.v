`timescale 1ns / 1ps
module nand_using_nor(
input wire a,
input wire b,
wire w1,
wire w2,
wire w3,
output wire y
    );
nor(w1,a,a);
nor(w2,b,b);
nor(w3,w1,w2);
nor(y,w3,w3);
endmodule