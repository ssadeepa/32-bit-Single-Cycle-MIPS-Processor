// 32-bit barrel shifter (logical/arithmetic, left/right)
module barrel_shift (d, sa, right, arith, sh);
    input  [31:0] d;      // data to shift
    input   [4:0] sa;     // shift amount
    input         right;  // 1=right, 0=left
    input         arith;  // 1=arithmetic, 0=logical
    output reg [31:0] sh;

    always @* begin
        if (!right)
            sh = d << sa;
        else if (!arith)
            sh = d >> sa;
        else
            sh = $signed(d) >>> sa;
    end
endmodule
