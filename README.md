# 32-bit Single Cycle MIPS Processor

A fully functional 32-bit single cycle MIPS processor implemented in Verilog HDL, built from the ground up. 
The design implements the MIPS single cycle datapath where every instruction completes in one clock cycle. It supports arithmetic, logic, shift, memory, branch, and jump instructions.

---

## Architecture

| Module | Description |
|---|---|
| `fa` + `carry_gp` | 1-bit full adder and carry generate/propagate logic |
| `cla2` → `cla32_core` | Hierarchical 32-bit carry lookahead adder (2→4→8→16→32-bit) |
| `adder32` | 32-bit adder wrapper (interface over `cla32_core`) |
| `barrel_shift` | Logical and arithmetic left/right barrel shifter |
| `add_sub32` | 32-bit adder/subtractor built on the CLA |
| `alu32` | 32-bit ALU — add, sub, and, or, xor, lui, sll, srl, sra |
| `rf32` | 32 × 32-bit register file with asynchronous reset |
| `ctrl_unit` | Dataflow style single cycle control unit |
| `mips_cpu` | Full datapath integrating all components |
| `imem` | 32-word instruction memory (ROM) |
| `dmem` | 32-word data memory (RAM) |
| `mips_top` | Top level wrapper connecting CPU and memories |

---

## Supported Instructions

| Type | Instructions |
|---|---|
| Arithmetic | `add` `sub` `addi` |
| Logic | `and` `or` `xor` `andi` `ori` `xori` `lui` |
| Shift | `sll` `srl` `sra` |
| Memory | `lw` `sw` |
| Branch | `beq` `bne` |
| Jump | `j` `jal` `jr` |

---

## Project Structure

```
├── fa.v              # 1-bit full adder
├── carry_gp.v        # Carry generate/propagate
├── cla2.v            # 2-bit CLA
├── cla4.v            # 4-bit CLA
├── cla8.v            # 8-bit CLA
├── cla16.v           # 16-bit CLA
├── cla32_core.v      # 32-bit CLA 
├── adder32.v         # 32-bit adder
├── add_sub32.v       # 32-bit adder/subtractor
├── barrel_shift.v    # Barrel shifter
├── alu32.v           # 32-bit ALU
├── mux_2x32.v        # 2-to-1 mux (32-bit)
├── mux_2x5.v         # 2-to-1 mux (5-bit)
├── mux_4x32.v        # 4-to-1 mux (32-bit)
├── reg32.v           # 32-bit D flip flop (PC register)
├── rf32.v            # 32x32 register file
├── ctrl_unit.v       # Control unit
├── mips_cpu.v        # CPU datapath
├── imem.v            # Instruction memory
├── dmem.v            # Data memory
├── mips_top.v        # Top level
└── mips_top_tb.v     # Testbench
```

---

## Verification

Functional correctness was verified using a MIPS program that generates the first 8 Fibonacci numbers and stores them to data memory using arithmetic, memory, branch, and jump instructions.

**Output in data memory after simulation:**

| Address | Value | Fibonacci |
|---|---|---|
| `0x00` | 0 | F(0) |
| `0x04` | 1 | F(1) |
| `0x08` | 1 | F(2) |
| `0x0c` | 2 | F(3) |
| `0x10` | 3 | F(4) |
| `0x14` | 5 | F(5) |
| `0x18` | 8 | F(6) |
| `0x1c` | 13 | F(7) |

---
