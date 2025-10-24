
// Copyright 2025 Julian Scheffers
// SPDX-License-Identifier: CERN-OHL-P-2.0

`timescale 1ns/1ps
`default_nettype none



module sim_test(
);
    reg clk;
    reg thingimajig;
    
    initial begin
        integer i;
        for (i = 0; i < 10; i = i + 1) begin
            #100 clk = 1;
            #100 clk = 0;
        end
    end
    
    always @(posedge clk) begin
        thingimajig <= !thingimajig;
    end
endmodule
