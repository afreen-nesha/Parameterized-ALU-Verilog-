# Parameterized ALU (Verilog)

## Overview

This project implements a **parameterized Arithmetic Logic Unit (ALU)** in Verilog HDL.
The ALU performs arithmetic and logical operations based on a 3-bit opcode and supports configurable data width using a parameter.

## Features

* Parameterized data width (`WIDTH`)
* Arithmetic operations: ADD, SUB
* Logical operations: AND, OR, XOR, NOT
* Shift operations: Shift Left, Shift Right
* Status flags: Zero (Z), Carry (C), Negative (N), Overflow (V)

## Operations

| Opcode | Operation   |
| ------ | ----------- |
| 000    | ADD         |
| 001    | SUB         |
| 010    | AND         |
| 011    | OR          |
| 100    | XOR         |
| 101    | NOT         |
| 110    | Shift Left  |
| 111    | Shift Right |

## Simulation

The design was simulated using **EDA Playground**.

Run the simulation:
https://www.edaplayground.com/x/BjJW

## Tools

* Verilog HDL
* EDA Playground
* EPWave waveform viewer
