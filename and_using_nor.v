`timescale 1ns / 1ps
module and_using_nor(
input wire a,
input wire b,
wire w1,
wire w2,
output wire y
    );
nor(w1,a,a);
nor(w2,b,b);
nor(y,w1,w2);
endmodule

