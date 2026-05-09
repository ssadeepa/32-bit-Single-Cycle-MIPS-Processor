// instruction memory (ROM, 32 words)
// Fibonacci Sequence Generator

//   Generates F(0)=0, F(1)=1, F(2)=1, F(3)=2, F(4)=3, F(5)=5, F(6)=8, F(7)=13

//   Stores 8 values to data memory at byte addresses 0x00-0x1C
//   Registers used:
//     $1 = F(n-2)  (previous-previous term)
//     $2 = F(n-1)  (previous term)
//     $3 = F(n)    (current term)
//     $4 = memory address pointer
//     $5 = loop counter

module imem (addr, inst);
    input  [31:0] addr;
    output [31:0] inst;

    wire [31:0] rom [0:31];

    // initialization 
    assign rom[5'h00] = 32'h20010000;   // addi $1, $0,0      
    assign rom[5'h01] = 32'h20020001;   // addi $2, $0, 1      
    assign rom[5'h02] = 32'h20040000;   // addi $4, $0, 0      
    assign rom[5'h03] = 32'h20050006;   // addi $5, $0, 6      

    // store F0 and F1
    assign rom[5'h04] = 32'hac810000;   // sw   $1, 0($4)       
    assign rom[5'h05] = 32'hac820004;   // sw   $2, 4($4)       
    assign rom[5'h06] = 32'h20840008;   // addi $4, $4, 8      

    // loop - generate and store 
    assign rom[5'h07] = 32'h00221820;   // add  $3, $1, $2      
    assign rom[5'h08] = 32'hac830000;   // sw   $3, 0($4)       
    assign rom[5'h09] = 32'h20840004;   // addi $4, $4, 4       
    assign rom[5'h0a] = 32'h00400820;   // add  $1, $2,$0      
    assign rom[5'h0b] = 32'h00601020;   // add  $2, $3, $0      
    assign rom[5'h0c] = 32'h20a5ffff;   // addi $5, $5, -1      
    assign rom[5'h0d] = 32'h14a0fff9;   // bne  $5, $0, loop    

    // infinite loop 
    assign rom[5'h0e] = 32'h0800000e;   // j finish          

    // unused slots
    assign rom[5'h0f] = 32'h00000000;
    assign rom[5'h10] = 32'h00000000;
    assign rom[5'h11] = 32'h00000000;
    assign rom[5'h12] = 32'h00000000;
    assign rom[5'h13] = 32'h00000000;
    assign rom[5'h14] = 32'h00000000;
    assign rom[5'h15] = 32'h00000000;
    assign rom[5'h16] = 32'h00000000;
    assign rom[5'h17] = 32'h00000000;
    assign rom[5'h18] = 32'h00000000;
    assign rom[5'h19] = 32'h00000000;
    assign rom[5'h1a] = 32'h00000000;
    assign rom[5'h1b] = 32'h00000000;
    assign rom[5'h1c] = 32'h00000000;
    assign rom[5'h1d] = 32'h00000000;
    assign rom[5'h1e] = 32'h00000000;
    assign rom[5'h1f] = 32'h00000000;

    assign inst = rom[addr[6:2]];  // word-addressed
endmodule
