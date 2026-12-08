//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 02/02/2025
// 
// Description:	
// Design for RISC-V register file
// 
//////////////////////////////////////////////////////////////////////////////////
module Register_File #(
	parameter 	DATA_WIDTH = 32
	) (
	//Input ports
	input 						clk,
	input 						rst,
	input						Reg_Write,
	input	[4:0]				Write_Register,
	input	[4:0]				Read_Register_1,
	input	[4:0]				Read_Register_2,
	input	[DATA_WIDTH-1:0]	Write_Data,
	//Output ports
	output	[DATA_WIDTH-1:0]	Read_Data_1,
	output	[DATA_WIDTH-1:0]	Read_Data_2	
);

	wire	[DATA_WIDTH-1:0]	one_hot;
	wire 	[DATA_WIDTH-1:0]	q [DATA_WIDTH-1:0];
	
	//One hot decoder
	Decoder	DEC (	.val_in		(Write_Register),
					.one_hot	(one_hot)				
				);

	//zero reg
	assign q[0] = 32'b0;

	//ra reg
	Register	ra 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[1] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[1])
					);

	//sp reg
	Register 	sp 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[2] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[2])
					);

	//gp reg
	Register 	gp 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[3] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[3])
					);

	//tp reg
	Register 	tp 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[4] & Reg_Write),
						.d		(Write_Data),
						.q		(q[4])
					);

	//t0 reg
	Register 	t0 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[5] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[5])
					);

	//t1 reg
	Register 	t1 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[6] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[6])
					);

	//t2 reg	
	Register 	t2 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[7] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[7])
					);

	//s0/fp reg
	Register 	s0_fp 	(	.clk	(clk),
							.rst	(rst),
							.en		(one_hot[8] & Reg_Write),
							.d		(Write_Data),
							.q 		(q[8])
						);

	//s1 reg
	Register 	s1 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[9] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[9])
					);

	//a0 reg
	Register 	a0 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[10] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[10])
					);
						
	//a1 reg
	Register 	a1	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[11] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[11])
					);

	//a2 reg
	Register 	a2 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[12] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[12])
					);

	//a3 reg
	Register 	a3 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[13] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[13])
					);

	//a4 reg
	Register 	a4 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[14] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[14])
					);

	//a5 reg
	Register 	a5 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[15] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[15])
					);

	//a6 reg
	Register 	a6 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[16] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[16])
					);

	//a7 reg
	Register 	a7 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[17] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[17])
					);

	//s2 reg
	Register 	s2 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[18] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[18])
					);

	//s3 reg
	Register 	s3 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[19] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[19])
					);

	//s4 reg
	Register 	s4 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[20] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[20])
					);

	//s5 reg
	Register 	s5 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[21] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[21])
					);

	//s6 reg
	Register 	s6 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[22] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[22])
					);

	//s7 reg
	Register 	s7 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[23] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[23])
					);

	//s8 reg
	Register 	s8 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[24] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[24])
					);

	//s9 reg
	Register 	s9 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[25] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[25])
					);

	//s10 reg					
	Register 	s10	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[26] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[26])
					);

	//s11 reg
	Register 	s11	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[27] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[27])
					);

	//t3 reg
	Register 	t3 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[28] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[28])
					);

	//t4 reg
	Register 	t4 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[29] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[29])
					);

	//t5 reg
	Register 	t5 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[30] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[30])
					);

	//t6 reg
	Register 	t6 	(	.clk	(clk),
						.rst	(rst),
						.en		(one_hot[31] & Reg_Write),
						.d		(Write_Data),
						.q 		(q[31])
					);

	//A output
	Mux32x1	rs1	(	.sel		(Read_Register_1),
					.I_0		(q[0]),
					.I_1		(q[1]),
					.I_2		(q[2]),
					.I_3		(q[3]),
					.I_4		(q[4]),
					.I_5		(q[5]),
					.I_6		(q[6]),
					.I_7		(q[7]),
					.I_8		(q[8]),
					.I_9		(q[9]),
					.I_10		(q[10]),
					.I_11		(q[11]),
					.I_12		(q[12]),
					.I_13		(q[13]),
					.I_14		(q[14]),
					.I_15		(q[15]),
					.I_16		(q[16]),
					.I_17		(q[17]),
					.I_18		(q[18]),
					.I_19		(q[19]),
					.I_20		(q[20]),
					.I_21		(q[21]),
					.I_22		(q[22]),
					.I_23		(q[23]),
					.I_24		(q[24]),
					.I_25		(q[25]),
					.I_26		(q[26]),
					.I_27		(q[27]),
					.I_28		(q[28]),
					.I_29		(q[29]),
					.I_30		(q[30]),
					.I_31		(q[31]),
					.mux_out	(Read_Data_1)
				);

	//B output
	Mux32x1 rs2	(	.sel		(Read_Register_2),
					.I_0		(q[0]),
					.I_1		(q[1]),
					.I_2		(q[2]),
					.I_3		(q[3]),
					.I_4		(q[4]),
					.I_5		(q[5]),
					.I_6		(q[6]),
					.I_7		(q[7]),
					.I_8		(q[8]),
					.I_9		(q[9]),
					.I_10		(q[10]),
					.I_11		(q[11]),
					.I_12		(q[12]),
					.I_13		(q[13]),
					.I_14		(q[14]),
					.I_15		(q[15]),
					.I_16		(q[16]),
					.I_17		(q[17]),
					.I_18		(q[18]),
					.I_19		(q[19]),
					.I_20		(q[20]),
					.I_21		(q[21]),
					.I_22		(q[22]),
					.I_23		(q[23]),
					.I_24		(q[24]),
					.I_25		(q[25]),
					.I_26		(q[26]),
					.I_27		(q[27]),
					.I_28		(q[28]),
					.I_29		(q[29]),
					.I_30		(q[30]),
					.I_31		(q[31]),
					.mux_out	(Read_Data_2)
				);	

endmodule
