// carry generate and propagate logic for CLA
module carry_gp (g, p, cin, g_out, p_out, cout);
    input [1:0] g, p;
    input       cin;
    output      g_out, p_out, cout;

    assign g_out = g[1] | (p[1] & g[0]);
    assign p_out = p[1] & p[0];
    assign cout  = g[0] | (p[0] & cin);
endmodule
