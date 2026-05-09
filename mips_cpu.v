// MIPS single-cycle CPU datapath
module mips_cpu (clk, rst_n, inst, mem_rd, pc, wmem, alu_out, mem_wr_data);
    input  [31:0] inst;          // fetched instruction
    input  [31:0] mem_rd;        // data from memory
    input         clk, rst_n;
    output [31:0] pc;
    output [31:0] alu_out;
    output [31:0] mem_wr_data;
    output        wmem;

    // instruction fields
    wire [5:0] op   = inst[31:26];
    wire [4:0] rs   = inst[25:21];
    wire [4:0] rt   = inst[20:16];
    wire [4:0] rd   = inst[15:11];
    wire [5:0] func = inst[5:0];
    wire [15:0] imm = inst[15:0];
    wire [25:0] addr= inst[25:0];

    // control signals
    wire [3:0] aluc;
    wire [1:0] pcsrc;
    wire wreg, regrt, m2reg, shift, aluimm, jal, sext;
    wire zero;

    // datapath wires
    wire [31:0] pc4, bpc, npc;
    wire [31:0] qa, qb;
    wire [31:0] alu_a, alu_b;
    wire [31:0] wd, result;
    wire [31:0] shamt  = {27'b0, inst[10:6]};
    wire [15:0] signex = {16{sext & inst[15]}};
    wire [31:0] imm32  = {signex, imm};
    wire [31:0] brdisp = {signex[13:0], imm, 2'b00};
    wire [31:0] jmptgt = {pc4[31:28], addr, 2'b00};
    wire [4:0]  wdest;
    wire [4:0]  wn = wdest | {5{jal}};

    ctrl_unit   cu   (op, func, zero, wmem, wreg, regrt, m2reg,
                      aluc, shift, aluimm, pcsrc, jal, sext);

    reg32       pcreg (npc, clk, rst_n, pc);
    adder32     pc_p4 (pc,  32'h4, 1'b0, pc4);
    adder32     br_pc (pc4, brdisp, 1'b0, bpc);

    mux_2x32    muxa  (qa, shamt,  shift,  alu_a);
    mux_2x32    muxb  (qb, imm32,  aluimm, alu_b);
    mux_2x32    muxm  (alu_out, mem_rd, m2reg, result);
    mux_2x32    muxwd (result, pc4, jal, wd);
    mux_2x5     muxrn (rd, rt, regrt, wdest);
    mux_4x32    muxpc (pc4, bpc, qa, jmptgt, pcsrc, npc);

    rf32        rfile (rs, rt, wd, wn, wreg, clk, rst_n, qa, qb);
    alu32       alu   (alu_a, alu_b, aluc, alu_out, zero);

    assign mem_wr_data = qb;
endmodule
