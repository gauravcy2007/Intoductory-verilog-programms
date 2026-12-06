`timescale 1ns / 1ps
module and_using_nand_tb;
reg a;
reg b;
wire w1;
wire y;
and_using_nand uut
    (
        .a(a),
        .b(b),
        .w1(w1),
        .y(y)
    );
initial begin
    a=0; b=0; #100;
    a=0; b=1; #100;
    a=1; b=0; #100;
    a=1; b=1; #100;
end
endmodule