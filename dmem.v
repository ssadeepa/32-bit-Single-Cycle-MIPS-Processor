// data memory (RAM, 32 words, word-addressed)
module dmem (clk, dout, din, addr, we);
    input         clk, we;
    input  [31:0] din, addr;
    output [31:0] dout;

    reg [31:0] ram [0:31];
    integer i;

    assign dout = ram[addr[6:2]];

    always @(posedge clk)
        if (we) ram[addr[6:2]] = din;

    initial begin
        for (i = 0; i < 32; i = i + 1)
            ram[i] = 32'b0;
        // preloaded test data
        ram[5'h14] = 32'h000000a3;
        ram[5'h15] = 32'h00000027;
        ram[5'h16] = 32'h00000079;
        ram[5'h17] = 32'h00000115;
    end
endmodule
