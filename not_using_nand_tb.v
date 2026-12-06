`timescale 1ns / 1ps
module not_using_nand_tb;
reg a;
wire y;
not_using_nand uut
    (
        .a(a),
        .y(y)
    );
initial begin
    a=0; #100;
    a=1; #100;
end
endmodule
