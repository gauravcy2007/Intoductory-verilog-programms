`timescale 1ns / 1ps
module xnor_using_nor(
input wire a,
input wire b,
wire w1,
wire w2,
wire w3,
output wire y
    );
nor(w1,a,b);
nor(w2,w1,a);
nor(w3,w1,b);
nor(y,w2,w3);
endmodule

