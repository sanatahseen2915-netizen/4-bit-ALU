# 4-Bit ALU Using Verilog

## Description

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL.
The ALU performs arithmetic and logical operations based on a 3-bit selection input.
A testbench is included to verify all eight supported operations.

## Operations

| ALU_Sel | Operation |
|--------|-----------|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | NOT A |
| 110 | Shift Left |
| 111 | Shift Right |

## Inputs

- A: 4-bit input
- B: 4-bit input
- ALU_Sel: 3-bit operation selector

## Outputs

- ALU_Out: 4-bit result
- Carry: Carry output for arithmetic operations

## Files

```text
4-bit-ALU/
├── src/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── README.md
└── expected_output.txt 