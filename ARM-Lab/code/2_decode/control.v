`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/19/2024 01:05:30 PM
// Design Name: 
// Module Name: control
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


module control(
    input wire [10:0] opcode,
    output reg reg2_loc,
    output reg uncondbranch,
    output reg branch,
    output reg mem_read,
    output reg mem_to_reg,
    output reg [1:0] alu_op,
    output reg mem_write,
    output reg alu_src,
    output reg reg_write
    );
    
    always @(*)begin
        casex (opcode)
        `ADD, `SUB: begin
            // Do Stuff here
            reg2_loc = 1'b0;
            alu_src = 1'b0;
            mem_to_reg = 1'b0;
            reg_write = 1'b1;
            mem_read = 1'b0;
            mem_write = 1'b0;
            branch = 1'b0;
            alu_op = `ALUOp_RTYPE;
            uncondbranch = 1'b0;
            end
        `CBZ: begin
            // do stuff here
            reg2_loc = 1'b1;
            alu_src = 1'b0;
            mem_to_reg = 1'b0;
            reg_write = 1'b0;
            mem_read = 1'b0;
            mem_write = 1'b0;
            branch = 1'b1;
            alu_op = `ALUOp_CBZ;
            uncondbranch = 1'b0;
            end
        `AND, `ORR: begin
            // Do Stuff here
            reg2_loc = 1'b0;
            alu_src = 1'b0;
            mem_to_reg = 1'b0;
            reg_write = 1'b1;
            mem_read = 1'b0;
            mem_write = 1'b0;
            branch = 1'b0;
            alu_op = `ALUOp_RTYPE;
            uncondbranch = 1'b0;
            end
        `LDUR: begin
            // Do Stuff here
            reg2_loc = 1'b0;
            alu_src = 1'b1;
            mem_to_reg = 1'b1;
            reg_write = 1'b1;
            mem_read = 1'b1;
            mem_write = 1'b0;
            branch = 1'b0;
            alu_op = `ALUOp_DTYPE;
            uncondbranch = 1'b0;
            end
        `STUR: begin
            // Do Stuff here
            reg2_loc = 1'b1;
            alu_src = 1'b1;
            mem_to_reg = 1'b0;
            reg_write = 1'b0;
            mem_read = 1'b0;
            mem_write = 1'b1;
            branch = 1'b0;
            alu_op = `ALUOp_DTYPE;
            uncondbranch = 1'b0;
            end
        `B: begin
            // Do Stuff here
            reg2_loc = 1'b0;
            alu_src = 1'b0;
            mem_to_reg = 1'b0;
            reg_write = 1'b0;
            mem_read = 1'b0;
            mem_write = 1'b0;
            branch = 1'b0;
            alu_op = `ALUOp_B;
            uncondbranch = 1'b1;
            end
        default: begin
            // always have a default case
            reg2_loc = 1'b0;
            alu_src = 1'b0;
            mem_to_reg = 1'b0;
            reg_write = 1'b0;
            mem_read = 1'b0;
            mem_write = 1'b0;
            branch = 1'b0;
            alu_op = 2'b00;
            uncondbranch = 1'b0;
            end
        endcase
    end
    
endmodule
