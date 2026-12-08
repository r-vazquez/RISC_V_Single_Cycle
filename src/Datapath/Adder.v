//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 02/02/2025
// 
// Description:	
// Design for a parameterized adder
// 
//////////////////////////////////////////////////////////////////////////////////
module Adder #(
	parameter	DATA_WIDTH = 32
	)(
	input signed	[DATA_WIDTH-1: 0]	A,
	input signed	[DATA_WIDTH-1: 0]	B,
	
	output 	 		[DATA_WIDTH-1: 0] 	Result
);
	
	assign Result = A + B;
			
endmodule
