//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 10/02/2025
// 
// Description:	
// Design for a paramaterized 2 to 1 Multiplexer
// 
//////////////////////////////////////////////////////////////////////////////////
module Mux2x1 #(
	parameter DATA_WIDTH = 32
	)(
	//Input ports
	input						sel,
	input	[DATA_WIDTH-1:0]	I_0,
	input	[DATA_WIDTH-1:0]	I_1,
	//Output ports
	output 	[DATA_WIDTH-1:0]	mux_out
);

	assign mux_out = sel ? I_1 : I_0;

endmodule
