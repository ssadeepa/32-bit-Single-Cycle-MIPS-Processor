// 4-bit carry lookahead adder
module cla4 (a, b, cin, g_out, p_out, s);
    input  [3:0] a, b;
    input        cin;
    output       g_out, p_out;
    output [3:0] s;

    wire [1:0] g, p;
    wire       c2;

    cla2 lo (a[1:0], b[1:0], cin, g[0], p[0], s[1:0]);
    cla2 hi (a[3:2], b[3:2], c2,  g[1], p[1], s[3:2]);
    carry_gp gp0 (g, p, cin, g_out, p_out, c2);
endmodule
