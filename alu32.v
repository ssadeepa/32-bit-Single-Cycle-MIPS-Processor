// 32-bit ALU
// aluc encoding: x000=ADD, x100=SUB, x001=AND, x101=OR
//                x010=XOR, x110=LUI, 0011=SLL, 0111=SRL, 1111=SRA
module alu32 (a, b, aluc, r, zero);
    input  [31:0] a, b;
    input   [3:0] aluc;
    output [31:0] r;
    output        zero;

    wire [31:0] res_and = a & b;
    wire [31:0] res_or  = a | b;
    wire [31:0] res_xor = a ^ b;
    wire [31:0] res_lui = {b[15:0], 16'h0};

    wire [31:0] mux_and_or  = aluc[2] ? res_or  : res_and;
    wire [31:0] mux_xor_lui = aluc[2] ? res_lui : res_xor;
    wire [31:0] res_as, res_sh;

    add_sub32 addsub (a, b, aluc[2], res_as);
    barrel_shift shu (b, a[4:0], aluc[2], aluc[3], res_sh);
    mux_4x32  out_mux(res_as, mux_and_or, mux_xor_lui, res_sh, aluc[1:0], r);

    assign zero = ~|r;
endmodule
