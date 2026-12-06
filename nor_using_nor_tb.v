`timescale 1ns / 1ps
module nor_using_nor_tb;
reg a;
reg b;
wire y;
nor_using_nor uut(
    .a(a),
    .b(b),
    .y(y)
);
initial begin
a=0; b=0; #100;
a=0; b=1; #100;
a=1; b=0; #100;
a=1; a=1; #100;
end
endmodule