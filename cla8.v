// 8-bit carry lookahead adder
module cla8 (a, b, cin, g_out, p_out, s);
    input  [7:0] a, b;
    input        cin;
    output       g_out, p_out;
    output [7:0] s;

    wire [1:0] g, p;
    wire       c4;

    cla4 lo (a[3:0], b[3:0], cin, g[0], p[0], s[3:0]);
    cla4 hi (a[7:4], b[7:4], c4,  g[1], p[1], s[7:4]);
    carry_gp gp0 (g, p, cin, g_out, p_out, c4);
endmodule
