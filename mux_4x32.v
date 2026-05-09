// 4-to-1 mux, 32-bit
module mux_4x32 (a0, a1, a2, a3, sel, y);
    input  [31:0] a0, a1, a2, a3;
    input   [1:0] sel;
    output [31:0] y;

    assign y = (sel == 2'b00) ? a0 :
               (sel == 2'b01) ? a1 :
               (sel == 2'b10) ? a2 : a3;
endmodule
