# Ouroboros Barrel Processor
This is a [barrel processor](https://en.wikipedia.org/wiki/Barrel_processor) based on RISC-V with custom extensions, built to serve as a GPU shader core.

## Features
- Configurability at elaboration time
    - 32-bit or 64-bit
    - Multiplier/divider latency
    - Entrypoint address
- Instruction sets
    - RISC-V base instruction set
    - Multiply/divide (M standard extention)
    - TODO: GPU-specific extensions.

*Note: Does not support the RISC-V privileged specification; the host system must handle faults and manage power.*

## HDL structure
- [hdl](hdl): The processor.
    - [modules](hdl/modules): Small subcomponents of the processor.
    - [pipeline](hdl/pipeline): Pipeline stages and building blocks.
- [sim](sim): Simulations and tests.
    - [test](sim/test): Verifies that the simulation toolchain is working.

## Architecture
*TODO: Place architecture diagram here.*

Pipeline stages rely solely on external pipeline registers with exception of MUL/DIV (which *additionally* have internal pipeline registers) and the instruction and data memory stages' read data (the memory port has built-in latency, so no pipeline register after it).
At reset, all HARTs start execution at the entrypoint address with *undefined* register contents.

### Special barrel processor considerations
The current HARTID is stored in the ID stage only as that is where the register file is.
The program counter cycles through the pipeline along with the matching instruction data.

### Special unstallable processor considerations
Ouroboros cannot stall (unless its clock is externally gated).
Due to this, the reset state of the pipeline is not zeroed, but corresponds to a NOP instruction at the matching stage of execution.
This also requires the memory interfaces to *never stall*; instead, the memory interface may abort the transfer and the affected HART will retry the entire instruction next cycle.
This imposes a different style of operation on potential caches; they do not stall the transfer, merely aborting it and fetching the affected line from main memory.
