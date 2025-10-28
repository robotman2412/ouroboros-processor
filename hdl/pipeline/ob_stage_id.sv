
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none
`include "ob_defines.svh"



/*
    Ouroboros processor Instruction Decode unit.
*/
module ob_stage_id#(
    // Number of HARTs.
    parameter n_hart    = -1,
    // Number of address bits.
    parameter alen      = 32,
    // Number of data bits.
    parameter dlen      = 32,
    // RVE: Only include 16 registers.
    parameter rve       = 0
)(
    // CPU clock.
    input  wire             clk,
    // Synchronous reset.
    input  wire             rst,
    // Base address of the instruction.
    input  wire [alen-1:0]  pc,
    // Current HART.
    input  wire [$clog2(n_hart)-1:0]    hartid,
    
    // Instruction data. *No pipeline register.*
    input  wire [31:0]      d_insn,
    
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
    // Register files.
    reg  [dlen-1:0]             regfile[nreg-1:1][n_hart];
    // RS1 register number.
    wire [4:0]                  rs1         = d_insn[19:15];
    // RS2 register number.
    wire [4:0]                  rs2         = d_insn[24:20];
    // RS2 value.
    logic[dlen-1:0]             data2;
    // Major opcode.
    logic[4:0]                  op_maj      = d_insn[6:2];
    
    assign                      q_rd        = d_insn[11:7];
    assign                      q_funct3    = d_insn[14:12];
    
    always_comb begin
        if (rs1 == 0) begin
            q_data1 = 0;
        end else begin
            q_data1 = regfile[hartid][rs1];
        end
        if (rs2 == 0) begin
            data2 = 0;
        end else begin
            data2 = regfile[hartid][rs2];
        end
        
        q_mux1   = 'bx;
        q_mux2   = 'bx;
        q_data2  = data2;
        q_mem_re = 0;
        q_mem_we = 0;
        
        if (op_maj == `RV_OP_LOAD || op_maj == `RV_OP_STORE) begin
            q_mux1      = 1;
            q_mux2      = 0;
            q_mem_re    = !op_maj[3];
            q_mem_we    = op_maj[3];
        end else if (op_maj == `RV_OP_OP || op_maj == `RV_OP_OP_IMM) begin
            q_mux1      = 0;
            q_mux2      = 0;
            if (!op_maj[3]) begin
                q_data2 = $signed(d_insn[31:20]);
            end
        end
    end
endmodule
