// 1-bit full adder with generate and propagate
module fa (a, b, cin, g, p, s);
    input  a, b, cin;
    output g, p, s;
    assign s = a ^ b ^ cin;   // sum
    assign g = a & b;          // generate
    assign p = a | b;          // propagate
endmodule
