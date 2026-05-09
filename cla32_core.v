// 32-bit carry lookahead adder (with g/p outputs)
module cla32_core (a, b, cin, g_out, p_out, s);
    input  [31:0] a, b;
    input         cin;
    output        g_out, p_out;
    output [31:0] s;

    wire [1:0] g, p;
    wire       c16;

    cla16 lo (a[15:0],  b[15:0],  cin, g[0], p[0], s[15:0]);
    cla16 hi (a[31:16], b[31:16], c16, g[1], p[1], s[31:16]);
    carry_gp gp0 (g, p, cin, g_out, p_out, c16);
endmodule
