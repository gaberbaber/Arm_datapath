`include "definitions.vh"

module mux#(
    parameter SIZE=8)(
    input [SIZE-1:0] a_in,
    input [SIZE-1:0] b_in,
    input control,
    output reg [SIZE-1:0] mux_out
    );
	
	// TODO: Add body of mux here
	always @(control, a_in, b_in)
	begin
	if (control == 0) 
	   mux_out = a_in;
	if (control ==1)
	   mux_out = b_in;
	end
    
endmodule
