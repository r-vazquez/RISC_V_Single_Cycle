//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 17/05/2025
// 
// Description:	
// Control signals for RISC-V (Single Cycle)
// 
//////////////////////////////////////////////////////////////////////////////////
module Main_Decoder (
	input	[6:0]	Op,

	output 			Mem_Write,
	output 			Reg_Write,
	output 			ALU_Src,
	output 	[1:0]	ALU_Op,
	output 	[1:0]	Result_Src,
	output 	[2:0]	Imm_Src,
	output			Branch,
	output			Jump
);

	localparam	LW 		= 7'b0000011,
				SW 		= 7'b0100011,
                RT 		= 7'b0110011,
				BEQ 	= 7'b1100011,
				IT_ALU	= 7'b0010011,
				JAL		= 7'b1101111,
				AUIPC	= 7'b0010111;

	reg 	[11:0]	control_bus;

	always@(Op) begin
		case (Op)
			LW	    :	control_bus = 12'b1_000_1_0_01_0_00_0;
			
			SW		:	control_bus = 12'b0_001_1_1_00_0_00_0;
			
			RT		:   control_bus = 12'b1_000_0_0_00_0_10_0;
			
			BEQ		:   control_bus = 12'b0_010_0_0_00_1_01_0;
						
			IT_ALU	: 	control_bus = 12'b1_000_1_0_00_0_10_0;

			JAL		: 	control_bus = 12'b1_011_0_0_10_0_00_1;

			AUIPC	: 	control_bus = 12'b1_100_1_0_11_0_00_0;

			default	:	control_bus = 12'b0_000_0_0_00_0_00_0;
		endcase
	end
	
	assign Reg_Write = control_bus[11];
	assign Imm_Src = control_bus[10:8];
	assign ALU_Src = control_bus[7];
	assign Mem_Write = control_bus[6];
	assign Result_Src = control_bus[5:4];
	assign Branch = control_bus[3];
	assign ALU_Op = control_bus[2:1];
	assign Jump = control_bus[0];
	
endmodule
