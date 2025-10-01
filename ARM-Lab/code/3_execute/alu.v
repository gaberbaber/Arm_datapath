`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2024 01:19:49 PM
// Design Name: 
// Module Name: alu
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


module alu(
    input wire [`WORD-1:0] a_in,
    input wire [`WORD-1:0] b_in,
    input wire [3:0] alu_control,
    output reg [`WORD-1:0] alu_result,
    output reg zero
    );
    
    always @(*)begin
        casex (alu_control)
        
        `ALU_PASS: begin
            // do stuff here
            alu_result = b_in;
            end
        
        `ALU_ORR: begin
            // Do Stuff here
            alu_result = a_in | b_in;
            end
        `ALU_ADD: begin
            // Do Stuff here
            alu_result = a_in + b_in;
            end
        `ALU_SUB: begin
            // Do Stuff here
            alu_result = a_in - b_in;
            end
        default: begin
            // always have a default case
            alu_result = a_in & b_in;
            end
        endcase
        zero = (alu_result == 0);
    end
endmodule
