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


module regfile(
    input wire read_clk,
    input wire write_clk,
    input wire reg_write,
    input wire [4:0] read_register1,
    input wire [4:0] read_register2,
    input wire [4:0] write_register,
    input wire [`WORD-1:0] write_data,
    output reg [`WORD-1:0] read_data1,
    output reg [`WORD-1:0] read_data2
    );
    
    reg [`WORD-1:0] rmem [31:0]; //32 registers of 64 bits
    
    
    always @(posedge(read_clk)) begin
       //if writing to register, 
       read_data1 = rmem[read_register1];
       read_data2 = rmem[read_register2];
       //
    end
    
    always @(posedge(write_clk)) begin
       if (reg_write) begin
            rmem[write_register] = write_data;
       end
    end
    
    initial
        $readmemb(`RMEMFILE, rmem);
    
endmodule
