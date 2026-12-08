//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 03/09/2025
// 
// Description:	
// RISC-V Core Testbench
// 
//////////////////////////////////////////////////////////////////////////////////
module RISC_V_Single_Cycle_TB;

	reg				clk_tb = 0;
	reg				rst_tb;

	RISC_V_Core	DUT	(	.clk		(clk_tb),
						.rst		(rst_tb)
					);

/*********************************************************/
	initial begin // Clock generator
		forever #2 clk_tb = !clk_tb;
	end
/*********************************************************/

	initial begin
		DUT.Data_Path.Data_Mem.ram[0] = 32'h10000000;		
		DUT.Data_Path.Data_Mem.ram[1] = 32'h0000000a;		
		DUT.Data_Path.Data_Mem.ram[2] = 32'h00000005;		
		DUT.Data_Path.Data_Mem.ram[3] = 32'h000000a0;	
		DUT.Data_Path.Data_Mem.ram[4] = 32'h00000050;	
		DUT.Data_Path.Data_Mem.ram[5] = 32'h00000001;	
		DUT.Data_Path.Data_Mem.ram[6] = 32'h00000a00;	
		DUT.Data_Path.Data_Mem.ram[7] = 32'h00005000;	
		DUT.Data_Path.Data_Mem.ram[8] = 32'h00a00000;	
		DUT.Data_Path.Data_Mem.ram[9] = 32'h05000000;	
		#0 	rst_tb = 1'b0;
		#1 	rst_tb = 1'b1;
	end

/*********************************************************/
	// One line per clock, sampled mid cycle so the values are settled.
	// The time marks are what the waveform figures are framed from.
	always @(negedge clk_tb) if (rst_tb)
		$display("t=%0t ns  pc=%h  inst=%h", $time,
			DUT.Data_Path.Curr_PC, DUT.Data_Path.Instr);

endmodule
