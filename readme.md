# RISC-V (RV32I) Processor in SystemVerilog

**Author:** Nguyen Tuan Dung  
**Subject:** Computer Architecture  
**University:** Ho Chi Minh University of Technology - VNUHCM  
**Semester:** HK261  
**Instructor:** Chau Tran Vinh Lam

A 32-bit RISC-V (RV32I) processor designed step by step in SystemVerilog,
from basic arithmetic cells up to a pipelined core with a memory-mapped
peripheral system.

## Repository Structure

| Folder | Description |
|---|---|
| `basic_cell/` | Basic building blocks: 32-bit adder/subtractor, shifters, multiplexers, decoders, ... |
| `singlecycle/` | Single-cycle RV32I core (PC, control unit, register file, immediate generator, ALU, branch comparator, load-store unit). |
| `singlecycle_with_peripherals/` | Single-cycle core + instruction/data memory + simple bus + memory-mapped peripherals. |
| `pipelined/` | 5-stage pipelined core (IF, ID, EX, MEM, WB) with hazard handling and branch prediction, on the same SoC as above. |

Each folder keeps its sources in `00_src/`.

## Features

- RV32I base integer instruction set
- Single-cycle and 5-stage pipelined implementations
- Pipeline: load-use stall (hazard detection unit), data forwarding (EX and ID stages), branch predictor (BPU) with misprediction recovery
- Simple bus with address decoder, write demux and read mux
- Peripherals: LED, 7-segment HEX display, switches, push buttons, timer, GPIO
- Byte-enable (byte / half-word / word) data memory access through the load-store unit

## Memory Map

| Region | Base address | Size / note |
|---|---|---|
| Instruction memory | `0x8000_0000` | 64 MiB |
| Data memory | `0x8400_0000` | 16 KiB |
| LED | `0x4000_0000` | |
| HEX display | `0x4000_1000` | |
| Switches | `0x4000_2000` | |
| Keys | `0x4000_3000` | |
| Timer | `0x4000_4000` | |
| GPIO | `0x4000_5000` | |
| Testbench device | `0x4000_F000` | simulation only |

## Simulation

Simulated with Synopsys VCS.

## Future Work

- 32-bit signed Booth radix-4 multiplier (Dadda compression tree, Brent-Kung adder)
- FPGA implementation