
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none
`include "ob_defines.svh"



/*
    Ouroboros processor Arithmetic and Logic Unit.
*/
module ob_stage_ex_alu#(
    // Number of HARTs.
    parameter n_hart    = -1,
    // Number of address bits.
    parameter alen      = 32,
    // Number of data bits.
    parameter dlen      = 32
)(
    // CPU clock.
    input  wire             clk,
    // Synchronous reset.
    input  wire             rst,
    // Base address of the instruction.
    input  wire [alen-1:0]  pc,
    
    // RS1 value.
    input  wire [dlen-1:0]  d_data1,
    // RS2/imm value.
    input  wire [dlen-1:0]  d_data2,
    // Operation mode, see the funct3 field of relevant instructions.
    input  wire [2:0]       d_funct3,
    
    // Memory address.
    output logic[dlen-1:0]  q_addr,
    // Computation result.
    output logic[dlen-1:0]  q_data,
    // Evaluated branch condition.
    output logic            q_branch
);
endmodule
