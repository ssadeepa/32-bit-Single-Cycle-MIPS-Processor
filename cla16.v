// 16-bit carry lookahead adder
module cla16 (a, b, cin, g_out, p_out, s);
    input  [15:0] a, b;
    input         cin;
    output        g_out, p_out;
    output [15:0] s;

    wire [1:0] g, p;
    wire       c8;

    cla8 lo (a[7:0],  b[7:0],  cin, g[0], p[0], s[7:0]);
    cla8 hi (a[15:8], b[15:8], c8,  g[1], p[1], s[15:8]);
    carry_gp gp0 (g, p, cin, g_out, p_out, c8);
endmodule
