// 2-to-1 mux, 32-bit
module mux_2x32 (a0, a1, sel, y);
    input  [31:0] a0, a1;
    input         sel;
    output [31:0] y;
    assign y = sel ? a1 : a0;
endmodule
