//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 17/05/2025
// 
// Description:	
// Design for a paramaterized 4 to 1 Multiplexer
// 
//////////////////////////////////////////////////////////////////////////////////
module Mux4x1 #(
	parameter	DATA_WIDTH = 32
	)(
	input		[1:0]				sel,
	input		[DATA_WIDTH-1:0]	I_0,
	input		[DATA_WIDTH-1:0]	I_1,
	input		[DATA_WIDTH-1:0]	I_2,
	input		[DATA_WIDTH-1:0]	I_3,
	
	output reg 	[DATA_WIDTH-1:0]	mux_out
);

	always@(*) begin
		case (sel)
			0	:	mux_out = I_0;
			1	:	mux_out = I_1;
			2	:	mux_out = I_2;
			3	:	mux_out = I_3;
		endcase	
	end	
endmodule
