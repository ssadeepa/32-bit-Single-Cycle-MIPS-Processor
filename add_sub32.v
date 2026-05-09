// 32-bit adder/subtractor
// sub=1 -> s = a - b,  sub=0 -> s = a + b
module add_sub32 (a, b, sub, s);
    input  [31:0] a, b;
    input         sub;
    output [31:0] s;

    wire [31:0] b_inv = b ^ {32{sub}};  // invert b when subtracting
    adder32 u0 (a, b_inv, sub, s);
endmodule
