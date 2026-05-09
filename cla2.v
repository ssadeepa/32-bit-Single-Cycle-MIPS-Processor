// 2-bit carry lookahead adder
module cla2 (a, b, cin, g_out, p_out, s);
    input  [1:0] a, b;
    input        cin;
    output       g_out, p_out;
    output [1:0] s;

    wire [1:0] g, p;
    wire       c1;

    fa bit0 (a[0], b[0], cin, g[0], p[0], s[0]);
    fa bit1 (a[1], b[1], c1,  g[1], p[1], s[1]);
    carry_gp gp0 (g, p, cin, g_out, p_out, c1);
endmodule
