`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/10/2024 05:31:36 PM
// Design Name: 
// Module Name: iDecode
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


module iDecode(
    input wire clk,
    input wire read_clk,
    input wire write_clk,
    input wire [`INSTR_LEN-1:0] instruction,
    input wire [`WORD-1:0] write_data,
    output wire [10:0] opcode,
    output wire [`WORD-1:0] sign_extended_output,
    output wire reg2_loc,
    output wire uncondbranch,
    output wire branch,
    output wire mem_read,
    output wire mem_to_reg,
    output wire [1:0] alu_op,
    output wire mem_write,
    output wire alu_src,
    output wire [`WORD-1:0] read_data1,
    output wire [`WORD-1:0] read_data2,
    output wire reg_write
    );
    
    wire [8:0] address;
    wire [4:0] rm_num;
    wire [4:0] rn_num;
    wire [4:0] rd_num;
    wire [4:0] mux_out;/*
    assign opcode = instruction[31:21];
    assign address = instruction[20:12];
    assign rm_num = instruction[20:16];
    assign rn_num = instruction[9:5];
    assign rd_num = instruction[4:0];*/
    
    instr_parse parser(
    .instruction(instruction),
    .rm_num(rm_num),
    .rn_num(rn_num),
    .rd_num(rd_num),
    .address(address),
    .opcode(opcode)
    );
    
    control control_instance(
    .opcode(opcode),
    .reg2_loc(reg2_loc),
    .uncondbranch(uncondbranch),
    .branch(branch),
    .mem_read(mem_read),
    .mem_to_reg(mem_to_reg),
    .alu_op(alu_op),
    .mem_write(mem_write),
    .alu_src(alu_src),
    .reg_write(reg_write)
    );
    
    mux #(5) mux1(
    .a_in(rm_num),
    .b_in(rd_num),
    .control(reg2_loc),
    .mux_out(mux_out)
    );
    
    
    regfile regfile1(
    .read_clk(read_clk), 
    .write_clk(write_clk),
    .read_register1(rn_num),
    .read_register2(mux_out),
    .write_register(rd_num),
    .write_data(write_data),
    .reg_write(reg_write),
    .read_data1(read_data1),
    .read_data2(read_data2)
    );
    
    
    sign_extender  sign_extender_instance(
    .instruction(instruction),
    .sign_extended_output(sign_extended_output)
    );
    
    

endmodule
