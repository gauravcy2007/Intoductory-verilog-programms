`timescale 1ns / 1ps
module nor_using_nor(
input wire a,
input wire b,
output wire y
    );
nor(y,a,b);
endmodule
