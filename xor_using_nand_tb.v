`timescale 1ns / 1ps
module xor_using_nand_tb;
reg a;
reg b;
wire w1;
wire w2;
wire w3;
wire y;
xor_using_nand uut
    (
        .a(a),
        .b(b),
        .w1(w1),
        .w2(w2),
        .w3(w3),
        .y(y)
    );
initial begin
    a=0; b=0; #100;
    a=0; b=1; #100;
    a=1; b=0; #100;
    a=1; b=1; #100;
end
endmodule
