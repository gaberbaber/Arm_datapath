`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2024 01:37:07 PM
// Design Name: 
// Module Name: alu_control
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


module alu_control(
    input wire [1:0] alu_op,
    input wire [10:0] opcode,
    output reg [3:0] alu_control
    );
    
    always @(*)begin
        casex (alu_op)
        
        `ALUOp_RTYPE: begin
            // Do Stuff here
            alu_control = `ALU_AND;
            alu_control[2] = opcode[9];
            alu_control[1] = opcode[3];
            alu_control[0] = opcode[8];
            end
        `ALUOp_DTYPE: begin
            // Do Stuff here
            alu_control = `ALU_ADD;
            end
        `ALUOp_B: begin
            // Do Stuff here
            alu_control = `ALU_ADD;
            end
        `ALUOp_CBZ: begin
            // Do Stuff here
            alu_control = `ALU_PASS;
            end
        default: begin
            // always have a default case
            alu_control = `ALU_AND;
            end
        endcase
    end
    
endmodule
