
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none



/*
    Ouroboros barrel processor.
*/
module ob_cpu#(
    parameter entrypoint    = 32'h1000_0000,
    parameter has_m         = 0,
    parameter has_a         = 0,
    parameter has_c         = 0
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
