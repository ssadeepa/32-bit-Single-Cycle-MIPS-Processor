// 32x32-bit register file (register 0 hardwired to 0)
module rf32 (ra, rb, wdata, wn, we, clk, rst_n, qa, qb);
    input  [31:0] wdata;
    input   [4:0] ra, rb, wn;
    input         we, clk, rst_n;
    output [31:0] qa, qb;

    reg [31:0] regs [1:31];
    integer i;

    assign qa = (ra == 0) ? 32'b0 : regs[ra];
    assign qb = (rb == 0) ? 32'b0 : regs[rb];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            for (i = 1; i < 32; i = i + 1)
                regs[i] <= 32'b0;
        else if (we && wn != 0)
            regs[wn] <= wdata;
    end
endmodule
