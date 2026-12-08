//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 17/05/2025
// 
// Description:	
// Main Control unit module for RISC-V (Single Cycle)
// 
//////////////////////////////////////////////////////////////////////////////////
module Control_Unit (
	input	[6:0]	Op,
	input 	[2:0] 	Funct3,
	input 		 	Funct7_5,
	input			Zero,
	
	output			PC_Src,
	output 			Mem_Write,
	output 			Reg_Write,
	output 			ALU_Src,
	output 	[2:0]	ALU_Control,
	output 	[1:0]	Result_Src,
	output 	[2:0]	Imm_Src
);
	
	wire			Jump;
	wire			Branch;
	wire	[1:0]	ALU_Op;

	assign PC_Src = (Zero & Branch) | Jump;

	Main_Decoder	Control_Signals		(	.Op			(Op),
											.Jump		(Jump),
											.Mem_Write	(Mem_Write),
											.Reg_Write	(Reg_Write),
											.ALU_Src	(ALU_Src),
											.ALU_Op		(ALU_Op),
											.Result_Src	(Result_Src),
											.Imm_Src	(Imm_Src),
											.Branch		(Branch)
										);
	
	ALU_Decoder	Operation	(	.ALU_Op			(ALU_Op),
								.Funct3			(Funct3),
								.Funct7_5		(Funct7_5),
								.Op_5			(Op[5]),
								.ALU_Control	(ALU_Control)
							);
	
endmodule
