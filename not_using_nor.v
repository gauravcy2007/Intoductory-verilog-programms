`timescale 1ns / 1ps
module not_using_nor(
input wire a,
output wire y
    );
nor(y,a,a);
endmodule
