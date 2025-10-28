
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none
`include "ob_defines.svh"



interface ob_mem_bus#(
    // Address bus size, at least 8.
    parameter alen = 32,
    // Data bus width, power of 2 >= 8.
    parameter dlen = 32
);
    // It is infeasible to stall the entire barrel processor, so the memory bus has no ready signals.

    // CPU -> MEM: Read enable.
    logic           re;
    // CPU -> MEM: Write enable.
    logic           we;
    // CPU -> MEM: Address.
    logic[alen-1:0] addr;
    // CPU -> MEM: Access size.
    logic[2:0]      asize;
    // CPU -> MEM: Write data.
    logic[dlen-1:0] wdata;
    // MEM -> CPU: Read data.
    logic[dlen-1:0] rdata;
    // MEM -> CPU: Transfer aborted (CPU must retry transfer).
    logic           abort;
    
    // Directions from CPU perspective.
    modport CPU (output re, we, addr, asize, wdata, input rdata);
    // Directions from MEM perspective.
    modport MEM (input re, we, addr, asize, wdata, output rdata);
endinterface
