// 32-bit D flip flop with async reset
module reg32 (d, clk, rst_n, q);
    input      [31:0] d;
    input             clk, rst_n;
    output reg [31:0] q;

    always @(posedge clk or negedge rst_n)
        if (!rst_n) q <= 32'b0;
        else        q <= d;
endmodule
