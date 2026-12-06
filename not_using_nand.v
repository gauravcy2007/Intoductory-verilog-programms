`timescale 1ns / 1ps
module not_using_nand
    (
        input wire a,
        output wire y
    );
nand(y,a,a);
endmodule
