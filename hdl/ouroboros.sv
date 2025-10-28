
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none
`include "ob_defines.svh"



/*
    The ouroboros barrel processor.
*/
module ouroboros_processor#(
    // Number of HARTs, at least 5.
    parameter n_hart    = 5,
    // Number of address bits.
    parameter alen      = 32,
    // Number of data bits.
    parameter dlen      = 32
)(
    // CPU clock.
    input  wire             clk,
    // Synchronous reset.
    input  wire             rst,
    // Program counter value at reset.
    input  wire [alen-1:0]  entry,
    
    // Instruction memory bus.
    ob_mem_bus.CPU          ibus,
    // Data memory bus.
    ob_mem_bus.CPU          dbus
);
    /* ==== Signal Definitions ==== */
    
    // Current HART.
    reg  [$clog2(n_hart)-1:0]   hartid;
    
    // PLR: Program Counter.
    reg  [alen-1:0] plr_pc[n_hart];
    // PLR: Instruction.
    reg  [31:0]     plr_insn[1:1];
    
    /* ==== Pipeline Composition ==== */
    
    /* ==== Synchronous Logic ==== */
    
    always @(posedge clk) begin
        // HARTID cycling logic.
        if (rst) begin
            hartid <= 0;
        end if (hartid == n_hart - 1) begin
            hartid <= 0;
        end else begin
            hartid <= hartid + 1;
        end
    end
    
    always @(posedge clk) begin
        // Pipeline register logic.
        integer i;
        if (rst) begin
            for (i = 0; i < n_hart; i = i + 1) begin
                plr_pc[i] <= entry;
            end
        end else begin
            plr_pc[0] <= plr_pc[n_hart - 1];
            for  (i = 0; i < n_hart - 1; i = i + 1) begin
                plr_pc[i + 1] <= plr_pc[i];
            end
        end
    end
endmodule
