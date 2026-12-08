//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 17/05/2025
// 
// Description:	
// Immediate generator for RISC-V
// 
//////////////////////////////////////////////////////////////////////////////////
module Imm_Generator (
	input		[2:0] 	ImmSrc,
	input		[24:0] 	in,
  	output reg	[31:0]	out
);

	always@(ImmSrc, in) begin
		out = 32'd0;
		case (ImmSrc)
			3'b000	:	out = {{20{in[24]}},in[24:13]};								//I-type
			3'b001	:	out = {{20{in[24]}},in[24:18],in[4:0]};						//S-type
			3'b010	:	out = {{19{in[24]}},in[24],in[0],in[23:18],in[4:1],1'b0};	//B-type
			3'b011	:	out = {{11{in[24]}},in[24],in[12:5],in[13],in[23:14],1'b0};	//J-type
			3'b100	:	out = {in[24:5],12'd0};										//U-type
			default	:	out = 32'd0;										//U-type
		endcase
	end
    
endmodule
