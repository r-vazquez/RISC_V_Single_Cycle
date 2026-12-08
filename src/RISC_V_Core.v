//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 17/05/2025
// 
// Description:	
// RISC-V Core module (Single Cycle)
// 
//////////////////////////////////////////////////////////////////////////////////
module RISC_V_Core (
    input 			clk,
    input 			rst
);

	wire	[6:0]	Op;
	wire	[2:0] 	Funct3;
	wire		 	Funct7_5;
	wire 			Mem_Write;
	wire 			Reg_Write;
	wire			ALU_Src;
	wire			PC_Src;
	wire 	[2:0]	ALU_Control;
	wire 	[1:0]	Result_Src;
	wire 	[2:0]	Imm_Src;
	wire			Zero;

	Control_Unit	Ctrl_Unit	(	.Op				(Op),
									.Funct3			(Funct3),
									.Funct7_5		(Funct7_5),
									.Zero			(Zero),
									.Mem_Write		(Mem_Write),
									.Reg_Write		(Reg_Write),
									.ALU_Src		(ALU_Src),
									.PC_Src			(PC_Src),
									.ALU_Control	(ALU_Control),
									.Result_Src		(Result_Src),
									.Imm_Src		(Imm_Src)
								);

	data_path	#(	.DATA_WIDTH(32)
				) 
				Data_Path	(	.clk			(clk),
								.rst			(rst),
								.Mem_Write		(Mem_Write),
								.Reg_Write		(Reg_Write),
								.ALU_Src		(ALU_Src),
								.PC_Src			(PC_Src),
								.ALU_Control	(ALU_Control),
								.Result_Src		(Result_Src),
								.Zero			(Zero),
								.Op				(Op),
								.Funct3			(Funct3),
								.Funct7_5		(Funct7_5),
								.Imm_Src		(Imm_Src)
							);    

endmodule
