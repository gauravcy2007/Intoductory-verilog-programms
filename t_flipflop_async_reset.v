module t_flipflop_async_reset(
input t,clk,rst,
output reg q = 1'b0
    );
    always @(posedge clk or posedge rst) begin
    if(rst == 1'b1) begin
    q <= 0; end
    else if(t == 1'b1) begin
    q <= ~q; end
    end
endmodule
