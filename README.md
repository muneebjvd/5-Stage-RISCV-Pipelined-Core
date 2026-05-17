# 5-Stage Pipelined RISC-V Processor (Verilog HDL)

A bare-metal, fully functional 5-stage pipelined RISC-V processor core designed and implemented from scratch using Verilog HDL. This project demonstrates advanced computer architecture principles by parallelizing instruction execution and resolving structural and data hazards through dedicated hardware forwarding and stalling units. 

---

## 🚀 Key System Features
* **5-Stage Pipeline Architecture:** Implements the classic RISC instruction pipeline: Instruction Fetch (IF), Instruction Decode (ID), Execute (EX), Memory Access (MEM), and Write Back (WB).
* **Core Instruction Set:** Fully supports a foundational subset of the RISC-V ISA, including Arithmetic/Logical operations (`ADD`, `SUB`), Memory operations (`LOAD`, `STORE`), and Control Flow operations (`BRANCH`).
* **Hazard Detection & Mitigation:** * Integrates a **Forwarding Unit** to bypass data hazards and resolve Read-After-Write (RAW) dependencies without sacrificing clock cycles.
  * Employs a **Stalling Mechanism (Pipeline Interlocking)** to seamlessly handle unavoidable load-use data hazards.
* **Modular RTL Design:** Separated into distinct Verilog modules (e.g., `pipeline_registers.v`, hazard units, ALUs) for clean synthesis and scalable hardware testing.

---

## 📐 Microarchitecture & Pipeline Flow

The processor divides instruction execution into five distinct hardware blocks separated by intermediate pipeline registers (e.g., `IF/ID`, `ID/EX`, `EX/MEM`, `MEM/WB`) to hold state data between clock cycles:

1. **Instruction Fetch (IF):** Fetches the next instruction from Instruction Memory and computes `PC + 4`.
2. **Instruction Decode (ID):** Parses the opcode, reads operands from the Register File, and generates control signals.
3. **Execute (EX):** The ALU performs mathematical and logical operations, and computes target branch addresses.
4. **Memory (MEM):** Handles Data Memory interactions (reading for `LOAD`, writing for `STORE`).
5. **Write Back (WB):** Commits the final computed results or memory data back into the Register File.

---

## 💻 Simulation & Synthesis Validation
This processor was thoroughly simulated and validated using standard EDA tools (such as Xilinx Vivado). 
* **Testbench Verification:** Custom assembly-level testbenches were written to verify individual instruction execution and complex pipeline dependencies.
* **Waveform Analysis:** All edge cases, including branch mispredictions and load-use stalls, were validated via timing waveform simulations to ensure clock-cycle accuracy.

---

## 📂 Source Code Structure

```text
├── src/
│   ├── core_processor.v       <- Top-level structural wrapper
│   ├── pipeline_registers.v   <- IF/ID, ID/EX, EX/MEM, MEM/WB registers
│   ├── alu.v                  <- Arithmetic Logic Unit
│   ├── forwarding_unit.v      <- Resolves Read-After-Write data hazards
│   ├── hazard_detection.v     <- Pipeline interlocking / load-use stalls
│   ├── register_file.v        <- 32-bit internal CPU registers
│   └── data_memory.v          <- Simulated RAM block
├── sim/
│   └── cpu_tb.v               <- Primary testbench for waveform validation
└── docs/
    └── processor_schematic.png <- RTL elaboration block design
