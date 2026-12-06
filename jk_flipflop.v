module jk_flipflop(
    input j,k,clk,
    output reg q = 1'b0
    );
    always @(posedge clk) begin
        if(j == 1'b1 && k == 1'b0) begin
        q <= 1'b1; end
        else if(j == 1'b0 && k == 1'b1) begin
        q <= 1'b0; end
        else if(j == 1'b1 && k == 1'b1) begin
        q <= ~q; end
    end
endmodule
