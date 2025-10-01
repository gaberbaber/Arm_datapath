`timescale 1ns / 1ps
`include "definitions.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/21/2024 01:51:57 PM
// Design Name: 
// Module Name: sign_extender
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


module sign_extender(
    input wire [`INSTR_LEN-1:0] instruction,
    output reg [`WORD-1:0] sign_extended_output
    );
    
    wire [10:0] opcode;
    assign opcode = instruction[31:21];
    
    always @(*)begin
        casex (opcode)
        /*`ADD, `SUB: begin
            // Do Stuff here
            end*/
        `CBZ: begin
            // do stuff here
            if (instruction[23] == 0) begin
                sign_extended_output = 64'd0;
                sign_extended_output[18:0] = instruction[23:5];
            end
            else begin
                sign_extended_output = 64'hFFFFFFFFFFFFFFFF;
                sign_extended_output[18:0] = instruction[23:5];
            end
            //sign_extended_output = {{44{instruction[23]}} , instruction[23:5]};
            end
        /*`AND, `ORR: begin
            // Do Stuff here
            end*/
        `LDUR: begin
            // Do Stuff here
            //reg [8:0] LD_address;
            if (instruction[20] == 0) begin
                sign_extended_output = 64'd0;
                sign_extended_output[8:0] = instruction[20:12];
            end
            else begin
                sign_extended_output = 64'hFFFFFFFFFFFFFFFF;
                sign_extended_output[8:0] = instruction[20:12];
            end
            end
        `STUR: begin
            // Do Stuff here
            //reg [8:0] ST_address;
            if (instruction[20] == 0) begin
                sign_extended_output = 64'd0;
                sign_extended_output[8:0] = instruction[20:12];
            end
            else begin
                sign_extended_output = 64'hFFFFFFFFFFFFFFFF;
                sign_extended_output[8:0] = instruction[20:12];
            end
            end
        `B: begin
            // Do Stuff here
            //reg [25:0] LD_address;
            if (instruction[25] == 0) begin
                sign_extended_output = 64'd0;
                sign_extended_output[25:0] = instruction[25:0];
            end
            else begin
                sign_extended_output = 64'hFFFFFFFFFFFFFFFF;
                sign_extended_output[25:0] = instruction[25:0];
            end
            end
        default: begin
            // always have a default case
            sign_extended_output = 64'd0;
            end
        endcase
    end
endmodule
