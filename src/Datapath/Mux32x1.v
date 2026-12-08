//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 02/02/2025
// 
// Description:	
// Design for a paramaterized 32 to 1 Multiplexer
// 
//////////////////////////////////////////////////////////////////////////////////
module Mux32x1 #(
	parameter DATA_WIDTH = 32
	) (
	//Input ports
	input			[4:0]				sel,
	input			[DATA_WIDTH-1:0]	I_0,
	input			[DATA_WIDTH-1:0]	I_1,
	input			[DATA_WIDTH-1:0]	I_2,
	input			[DATA_WIDTH-1:0]	I_3,
	input			[DATA_WIDTH-1:0]	I_4,
	input			[DATA_WIDTH-1:0]	I_5,
	input			[DATA_WIDTH-1:0]	I_6,
	input			[DATA_WIDTH-1:0]	I_7,
	input			[DATA_WIDTH-1:0]	I_8,
	input			[DATA_WIDTH-1:0]	I_9,
	input			[DATA_WIDTH-1:0]	I_10,
	input			[DATA_WIDTH-1:0]	I_11,
	input			[DATA_WIDTH-1:0]	I_12,
	input			[DATA_WIDTH-1:0]	I_13,
	input			[DATA_WIDTH-1:0]	I_14,
	input			[DATA_WIDTH-1:0]	I_15,
	input			[DATA_WIDTH-1:0]	I_16,
	input			[DATA_WIDTH-1:0]	I_17,
	input			[DATA_WIDTH-1:0]	I_18,
	input			[DATA_WIDTH-1:0]	I_19,
	input			[DATA_WIDTH-1:0]	I_20,
	input			[DATA_WIDTH-1:0]	I_21,
	input			[DATA_WIDTH-1:0]	I_22,
	input			[DATA_WIDTH-1:0]	I_23,
	input			[DATA_WIDTH-1:0]	I_24,
	input			[DATA_WIDTH-1:0]	I_25,
	input			[DATA_WIDTH-1:0]	I_26,
	input			[DATA_WIDTH-1:0]	I_27,
	input			[DATA_WIDTH-1:0]	I_28,
	input			[DATA_WIDTH-1:0]	I_29,
	input			[DATA_WIDTH-1:0]	I_30,
	input			[DATA_WIDTH-1:0]	I_31,
	//Output ports
	output reg 		[DATA_WIDTH-1:0]	mux_out
);
	
	always@(*) begin
		case (sel)
			0	:	mux_out = I_0;
			1	:	mux_out = I_1;
			2	:	mux_out = I_2;
			3	:	mux_out = I_3;
			4	:	mux_out = I_4;
			5	:	mux_out = I_5;
			6	:	mux_out = I_6;
			7	:	mux_out = I_7;
			8	:	mux_out = I_8;
			9	:	mux_out = I_9;
			10	:	mux_out = I_10;
			11	:	mux_out = I_11;
			12	:	mux_out = I_12;
			13	:	mux_out = I_13;
			14	:	mux_out = I_14;
			15	:	mux_out = I_15;
			16	:	mux_out = I_16;
			17	:	mux_out = I_17;
			18	:	mux_out = I_18;
			19	:	mux_out = I_19;
			20	:	mux_out = I_20;
			21	:	mux_out = I_21;
			22	:	mux_out = I_22;
			23	:	mux_out = I_23;
			24	:	mux_out = I_24;
			25	:	mux_out = I_25;
			26	:	mux_out = I_26;
			27	:	mux_out = I_27;
			28	:	mux_out = I_28;
			29	:	mux_out = I_29;
			30	:	mux_out = I_30;
			31	:	mux_out = I_31;
		endcase	
	end	
endmodule
