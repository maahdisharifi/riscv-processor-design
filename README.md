# RISC-V Processor & Digital Hardware Design

**Computer Architecture | Verilog HDL | RTL Design | RISC-V (RV32I)**

A collection of four hardware design projects developed as part of a Computer Architecture course. The projects progress from an unsigned fixed-point arithmetic unit to three 32-bit RISC-V processor microarchitectures: single-cycle, multi-cycle, and five-stage pipelined.

The repository demonstrates hands-on experience in modular RTL design, datapath and control unit development, finite-state machines, instruction decoding, and pipeline hazard management.

## Projects

| Project | Design | Key Concepts |
| :--- | :--- | :--- |
| [CA1](CA1/) | Unsigned Fixed-Point Divider | Digital arithmetic, structural Verilog, FSM control |
| [CA2](CA2/) | Single-Cycle RISC-V Processor | Datapath design, combinational control, instruction decoding |
| [CA3](CA3/) | Multi-Cycle RISC-V Processor | Sequential control, hardware reuse, intermediate registers |
| [CA4](CA4/) | Five-Stage Pipelined RISC-V Processor | Pipeline registers, forwarding logic, stalls and flushes |

### CA1 - Unsigned Fixed-Point Divider

A modular 10-bit divider for unsigned fixed-point operands with six integer bits and four fractional bits.

- Iterative shift-and-subtract division algorithm.
- Separate structural datapath and FSM-based control unit.
- Registers, multiplexers, accumulator, comparator, subtractor, and iteration counter.
- Divide-by-zero and overflow detection, with `start`, `busy`, and `valid` control signals.
- Testbench stimuli for normal division and exceptional inputs.

[Source code](CA1/) | [Assignment](CA1/CA%2301.pdf) | [Design report](CA1/report.pdf)

### CA2 - Single-Cycle RISC-V Processor

A 32-bit processor design in which each instruction is intended to execute within a single clock cycle.

- Modular ALU, register file, program counter, immediate generator, and datapath.
- Combinational instruction decoder and control logic.
- Separate instruction and data memories.
- Assembly test program for finding the maximum element of an integer array.

[Source code](CA2/) | [Assignment](CA2/CA%2302.pdf) | [Design report](CA2/report.pdf)

### CA3 - Multi-Cycle RISC-V Processor

A multi-cycle implementation of the same instruction subset, organized around an FSM that sequences instruction execution across multiple clock cycles.

- Shared ALU and unified instruction/data memory.
- Multi-cycle control for instruction fetch, decode, execution, memory access, and write-back.
- Intermediate registers for operands, ALU results, instructions, and memory data.
- Memory initialization file and simulation testbench.

[Source code](CA3/) | [Assignment](CA3/CA%2303.pdf) | [Design report](CA3/report.pdf)

### CA4 - Five-Stage Pipelined RISC-V Processor

A pipelined processor design that overlaps instruction execution across five stages:

`IF -> ID -> EX -> MEM -> WB`

- Dedicated IF/ID, ID/EX, EX/MEM, and MEM/WB pipeline registers.
- Hazard detection and operand forwarding logic for data dependencies.
- Load-use stall and pipeline flush control.
- Branch and jump decision logic for control hazards.
- Integrated datapath and processor testbench.

![Pipelined processor datapath](CA4/dp.png)

[Source code](CA4/) | [Assignment](CA4/CA%2304.pdf)

## Target Instruction Set

The three processor designs target the following 20 instructions from the RV32I base integer instruction set, as specified in the course assignments:

| Format | Instructions |
| :--- | :--- |
| R-Type | `add`, `sub`, `and`, `or`, `slt`, `sltu` |
| I-Type | `lw`, `addi`, `xori`, `ori`, `slti`, `sltiu`, `jalr` |
| S-Type | `sw` |
| B-Type | `beq`, `bne`, `blt`, `bge` |
| U-Type | `lui` |
| J-Type | `jal` |

## Simulation & Testing

Each project includes a Verilog testbench (`tb.v`). Open the relevant project directory in a Verilog simulator, compile its source files, and select `tb` as the simulation top module. Run each project independently because module names are reused across directories.

- CA1: fixed-point division and exception scenarios.
- CA2-CA4: processor execution using preloaded instructions; the assignment test case is an array maximum-search program.
- CA2 and CA3 include memory initialization files. CA4 references a `data.txt` file that is not included in its directory and needs to be supplied before running the intended memory-based test.



## Technical Skills

- **Hardware description:** Verilog HDL, structural and behavioral modeling, RTL design.
- **Computer architecture:** RISC-V ISA, CPU microarchitecture, datapath and control unit design.
- **Digital logic:** fixed-point arithmetic, combinational and sequential circuits, finite-state machines.
- **Pipelining:** data and control hazards, forwarding, stalling, and flushing.
- **Testing:** Verilog testbenches, simulation stimuli, assembly-level test programs, and memory initialization.
# RISC-V Processor and Hardware Design Projects

This repository contains a collection of hardware design projects implemented in Verilog for a Computer Architecture course. The projects focus on building foundational computational units and progressively designing a fully functional processor. The repository starts with the structural design of an unsigned fixed-point divider. Following this, it showcases the step-by-step implementation of a RISC-V processor using three distinct microarchitectures: a Single-Cycle data path , a Multi-Cycle implementation , and a fully Pipelined architecture equipped with hazard detection and forwarding units. Each project directory includes the complete Verilog source code, corresponding testbenches and assembly test programs.
