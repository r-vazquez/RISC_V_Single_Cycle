//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 02/02/2025
// 
// Description:	
// Design for a paramaterized register based on a D-FF
// 
//////////////////////////////////////////////////////////////////////////////////
module Register #(
	parameter	DATA_WIDTH = 32,
	parameter 	RESET_VALUE = 0
	) (
	//Input ports
	input 							clk,
	input 							rst,
	input							en,
	input		[DATA_WIDTH-1:0]	d,
	//Output ports
	output reg	[DATA_WIDTH-1:0]	q	
);

	always@(posedge clk, negedge rst) begin
		if (!rst)
			q <= RESET_VALUE; //Default rst value
		else if (en)
			q <= d;
		else
			q <= q;
	end
	
endmodule
