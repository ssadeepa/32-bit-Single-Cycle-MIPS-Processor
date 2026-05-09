`timescale 1ns/1ns
module mips_top_tb;
    reg         clk, rst_n;
    wire [31:0] inst, pc, alu_out, mem_out;

    mips_top dut (clk, rst_n, pc, inst, alu_out, mem_out);

    initial begin
              rst_n = 0;
              clk   = 1;
        #1    rst_n = 1;
        #1399 $finish;
    end

    always #10 clk = ~clk;
endmodule
