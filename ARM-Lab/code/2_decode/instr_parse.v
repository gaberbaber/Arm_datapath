`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/14/2024 01:20:44 PM
// Design Name: 
// Module Name: instr_parse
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


module instr_parse(
    input [`INSTR_LEN-1:0] instruction,
    output [10:0] opcode,
    output [8:0] address,
    output [4:0] rm_num,
    output [4:0] rn_num,
    output [4:0]rd_num
    );
    
    assign opcode = instruction[31:21];
    assign address = instruction[20:12];
    assign rm_num = instruction[20:16];
    assign rn_num = instruction[9:5];
    assign rd_num = instruction[4:0];
    
endmodule
