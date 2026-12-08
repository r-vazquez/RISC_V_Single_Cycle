//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 10/02/2025
// 
// Description:	
// Design for a parameterized Single Port ROM
// 
//////////////////////////////////////////////////////////////////////////////////
module Single_Port_ROM #(
	parameter	ADDRESS_WIDTH = 32,
	parameter	DATA_WIDTH = 32,
	parameter 	MEMORY_DEPTH = 100
	)(
	//Input ports
	input							clk,
	input 		[ADDRESS_WIDTH-1:0]	Address,
	//Output ports
	output reg 	[DATA_WIDTH-1:0] 	Read_Data
);

	reg 	[DATA_WIDTH-1:0] 	rom[MEMORY_DEPTH-1:0];

	initial begin
		$readmemh("../assembly_code/program.hex", rom);
	end

	always@(Address) begin
		Read_Data = rom[Address];
	end
endmodule
