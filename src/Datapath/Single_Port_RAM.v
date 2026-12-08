//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 10/02/2025
// 
// Description:	
// Design for a parameterized Single Port RAM
// 
//////////////////////////////////////////////////////////////////////////////////
module Single_Port_RAM #(
	parameter	ADDRESS_WIDTH = 32,
	parameter 	DATA_WIDTH = 32,
	parameter	MEMORY_DEPTH = 100
	)(
	//Input ports		
	input 						clk,
	input 						Write_Enable,
	input 	[DATA_WIDTH-1:0]	Write_Data,
	input	[ADDRESS_WIDTH-1:0]	Address,
	//Output ports
	output	[DATA_WIDTH-1:0] 	Read_Data
);
	//localparam	MEMORY_DEPTH = 2**ADDRESS_WIDTH;

	reg	[DATA_WIDTH-1:0] 	ram[MEMORY_DEPTH-1:0];

	always@(posedge clk) begin
		if (Write_Enable)
			ram[Address] <= Write_Data;
	end

	assign Read_Data = ram[Address];

endmodule
