// 32-bit adder wrapper (g, p are internal)
module adder32 (a, b, cin, s);
    input  [31:0] a, b;
    input         cin;
    output [31:0] s;

    wire g_unused, p_unused;
    cla32_core core (a, b, cin, g_unused, p_unused, s);
endmodule
