//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 17/05/2025
// 
// Description:	
// ALU decoder module for RISC-V (Single Cycle) operation control
// 
//////////////////////////////////////////////////////////////////////////////////

module ALU_Decoder (
	input 		[1:0]	ALU_Op,
	input 		[2:0]	Funct3,
	input 				Funct7_5,
	input				Op_5,
	
	output reg	[2:0]	ALU_Control
);

	localparam	LW_SW 	= 7'b00_xxx_xx,
				BEQ		= 7'b01_xxx_xx,
				ADD0	= 7'b10_000_00,
				ADD1	= 7'b10_000_01,
				ADD2	= 7'b10_000_10,
				SUB		= 7'b10_000_11,
				SLT		= 7'b10_010_xx,
				OR		= 7'b10_110_xx,
				AND		= 7'b10_111_xx;
						  
	always@(ALU_Op,Funct3,Op_5,Funct7_5) begin
		casex({ALU_Op,Funct3,Op_5,Funct7_5})
			LW_SW	:	ALU_Control = 3'b000;
			BEQ 	: 	ALU_Control = 3'b001;
			ADD0 	: 	ALU_Control = 3'b000;
			ADD1 	: 	ALU_Control = 3'b000;
			ADD2 	: 	ALU_Control = 3'b000;
			SUB 	: 	ALU_Control = 3'b001;
			SLT 	: 	ALU_Control = 3'b101;
			OR 		: 	ALU_Control = 3'b011;
			AND 	: 	ALU_Control = 3'b010;
			default	:	ALU_Control = 3'b000;
		endcase
	end

endmodule
