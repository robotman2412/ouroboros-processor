
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none
`include "ob_defines.svh"



/*
    Ouroboros processor instruction fetch unit.
*/
module ob_stage_if#(
    // Number of HARTs.
    parameter n_hart    = -1,
    // Number of address bits.
    parameter alen      = 32
)(
    // CPU clock.
    input  wire             clk,
    // Synchronous reset.
    input  wire             rst,
    // Base address of the instruction.
    input  wire [alen-1:0]  pc,
    
    // Instruction data. *No pipeline register.*
    output logic[31:0]      q_insn,
    
    // Instruction memory bus.
    ob_mem_bus.CPU          ibus
);
    reg           rst_reg;
    
    assign ibus.re      = 1;
    assign ibus.we      = 0;
    assign ibus.addr    = pc;
    assign ibus.asize   = 2;
    assign ibus.wdata   = 'bx;
    
    always_comb begin
        if (rst_reg || ibus.abort) begin
            // Stall; this fake jump ensures that the HART will retry next loop.
            q_insn <= 32'h0000_006f;
        end else begin
            q_insn <= ibus.rdata;
        end
    end
    
    always @(posedge clk) begin
        rst_reg <= rst;
    end
endmodule
