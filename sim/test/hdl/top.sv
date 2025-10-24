
// Copyright © 2024, Julian Scheffers, see LICENSE for more information

`timescale 1ns/1ps



typedef struct packed {
    byte goober;
} struct_name;

module top(
    input logic clk
);
    logic     rst    = 1;
    reg       goober = 0;
    reg[31:0] cycle;
    struct_name mystruct_ok;
    always @(posedge clk) begin
        rst   <= 0;
        cycle <= cycle + 1;
        goober <= ~goober;
        mystruct_ok.goober <= mystruct_ok.goober + 1;
    end
endmodule
