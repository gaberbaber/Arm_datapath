`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/27/2024 01:13:51 PM
// Design Name: 
// Module Name: iExecute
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


module iExecute(
    input wire [`WORD-1:0] cur_pc,
    input wire [`WORD-1:0] sign_extended_output,
    input wire [1:0] alu_op,
    input wire alu_src,
    input wire [10:0] opcode, 
    input wire [`WORD-1:0] read_data1, 
    input wire [`WORD-1:0] read_data2,     
    output wire [`WORD-1:0] branch_target,
    output wire [`WORD-1:0] alu_result,
    output wire zero
    );
    
    wire [`WORD-1:0] myALUin2;
    wire [3:0] alu_control;
    
    alu myALU(
        .a_in(read_data1),
        .b_in(myALUin2),
        .alu_control(alu_control),
        .alu_result(alu_result),
        .zero(zero)
    );
    
    mux #(`WORD) UUT_64(   
        .a_in(read_data2),
        .b_in(sign_extended_output),
        .control(alu_src),
        .mux_out(myALUin2)
    );
    
    adder UUT(
        .a_in(cur_pc),
        .b_in(sign_extended_output << 2),
        .add_out(branch_target)
    );
    
    alu_control myALUControl(
        .alu_op(alu_op),
        .opcode(opcode),
        .alu_control(alu_control)
    );
    
endmodule
