`timescale 1ns / 1ps
module or_using_nor(
input wire a,
input wire b,
wire w1,
output wire y
    );
nor(w1,a,b);
nor(y,w1,w1);
endmodule

