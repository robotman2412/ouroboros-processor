
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none



/*
    The ouroboros barrel processor.
*/
module ouroboros_processor#(
    // Program counter value at reset.
    parameter entry     = 32'h1000_0000,
    // Number of HARTs.
    parameter n_hart    = -1,
    // Number of address bits.
    parameter alen      = 32
)(
    // CPU clock.
    input  wire     clk,
    // Synchronous reset.
    input  wire     rst,
    
    // Instruction memory bus.
    ob_mem_bus.CPU  ibus,
    // Data memory bus.
    ob_mem_bus.CPU  dbus
);
endmodule
