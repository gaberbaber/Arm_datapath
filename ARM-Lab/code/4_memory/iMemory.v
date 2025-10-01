`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/15/2024 01:06:20 PM
// Design Name: 
// Module Name: regfile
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


module iMemory(
    input wire uncondbranch,
    input wire branch,
    input wire clk,
    input wire zero,
    input wire mem_read,
    input wire mem_write,
    input wire [`WORD-1:0] mem_write_data,
    output wire pc_src,
    output reg [`WORD-1:0] mem_read_data,
    input wire [`WORD-1:0] mem_address
    );
    
    
    reg [`WORD-1:0] dmem [31:0]; //32 registers of 64 bits
    assign pc_src = uncondbranch || (branch && zero);
    
    always @(posedge(clk)) begin
        if (mem_read) begin
            mem_read_data = dmem[mem_address/8];
        end
        else begin
            mem_read_data = `WORD'dZ;
        end
        
        if (mem_write) begin
            dmem[mem_address/8] = mem_write_data;
        end
    end
    
    initial
        $readmemb(`DMEMFILE, dmem);
    
endmodule
