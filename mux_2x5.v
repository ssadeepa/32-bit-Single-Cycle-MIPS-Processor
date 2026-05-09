// 2-to-1 mux, 5-bit
module mux_2x5 (a0, a1, sel, y);
    input  [4:0] a0, a1;
    input        sel;
    output [4:0] y;
    assign y = sel ? a1 : a0;
endmodule
