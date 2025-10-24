
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none



/*
    Ouroboros processor instruction fetch unit.
*/
module ob_stage_if#(
    // Program counter value at reset.
    parameter entry     = 32'h1000_0000,
    // Number of HARTs.
    parameter n_hart    = -1,
    // Number of address bits.
    parameter alen      = 32
)(
    // CPU clock.
    input  wire             clk,
    // Synchronous reset.
    input  wire             rst,
    
    // Instruction memory bus.
    ob_mem_bus.CPU          ibus,
    
    // Base address of the instruction.
    input  wire [alen-1:0]  d_pc,
    
    // Abort instruction execution, try again next loop.
    output logic            q_abort,
    // Base address of the instruction.
    output logic[alen-1:0]  q_pc,
    // Instruction data. *No pipeline register.*
    output logic[31:0]      q_insn
);
    reg[alen-1:0] pc_reg;
    reg           reset_abort;
    
    assign ibus.re      = 1;
    assign ibus.we      = 0;
    assign ibus.addr    = d_pc;
    assign ibus.asize   = 2;
    assign ibus.wdata   = 'bx;
    assign q_insn       = ibus.rdata;
    assign q_valid      = ibus.valid;
    
    always @(posedge clk) begin
        if (rst) begin
            pc_reg      <= entrypoint;
            reset_abort <= 1;
        end else begin
            pc_reg      <= d_pc;
            reset_abort <= 0;
        end
    end
endmodule
