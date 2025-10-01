`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/31/2024 01:56:16 PM
// Design Name: 
// Module Name: iFetch
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module iFetch#(
    parameter SIZE = 16) (
    input clk,
    input clk_delayed,
    input reset,
    input pc_src,
    input [`WORD-1:0] branch_target,
    output wire [`INSTR_LEN - 1:0] instruction,
    output [`WORD-1:0] cur_pc
    );
    
    //internals
    wire [`WORD-1:0] incremented_pc;
    wire [`WORD-1:0] new_pc;
    
    //instances
    adder adder1(
    .a_in(cur_pc),
    .b_in(`WORD'd4),
    .add_out(incremented_pc)
    );
    
    mux #(`WORD) mux1(   
    .a_in(incremented_pc),
    .b_in(branch_target),
    .control(pc_src),
    .mux_out(new_pc)
    );
    
    register PC(
    .clk(clk),
    .reset(reset),
    .D(new_pc),
    .Q(cur_pc)
    );
    
    instr_mem #(64) instr_mem1(
    .clk(clk_delayed),/////////////////clk vs clk_delay
    .pc(cur_pc),
    .instruction(instruction)
    );
    
    
endmodule
