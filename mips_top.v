// MIPS single cycle top level
module mips_top (clk, rst_n, pc, inst, alu_out, mem_out);
    input         clk, rst_n;
    output [31:0] pc, inst, alu_out, mem_out;

    wire [31:0] wr_data;
    wire        wmem;

    mips_cpu cpu  (clk, rst_n, inst, mem_out, pc, wmem, alu_out, wr_data);
    imem     imem (pc, inst);
    dmem     dmem (clk, mem_out, wr_data, alu_out, wmem);
endmodule
