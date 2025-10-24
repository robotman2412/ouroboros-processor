
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none



/*
    Ouroboros processor Instruction Decode unit.
*/
module ob_stage_if#(
    // Program counter value at reset.
    parameter entry     = 32'h1000_0000,
    // Number of HARTs.
    parameter n_hart    = -1,
    // Number of address bits.
    parameter alen      = 32,
    // RVE: Only include 16 registers.
    parameter rve       = 0
)(
    // CPU clock.
    input  wire             clk,
    // Synchronous reset.
    input  wire             rst,
    
    // Abort instruction execution, try again next loop.
    input  wire             d_abort,
    // Base address of the instruction.
    input  wire [alen-1:0]  d_pc,
    // Instruction data. *No pipeline register.*
    input  wire [31:0]      d_insn,
    
    // Base address of the instruction.
    output logic[alen-1:0]  q_pc,
    // RS1 value.
    output logic[dlen-1:0]  q_data1,
    // RS2/imm value.
    output logic[dlen-1:0]  q_data2,
    // Destination register.
    output logic[4:0]       q_rd,
    // ALU (0) / memory (1) mux.
    output logic            q_mux1,
    // ALU, memory (0) / MULDIV (1) mux.
    output logic            q_mux2,
    // Operation mode, see the funct3 field of relevant instructions.
    output logic[2:0]       q_funct3,
    // Memory read enable.
    output logic            q_mem_re,
    // Memory write enable.
    output logic            q_mem_we
);
endmodule
