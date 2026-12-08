//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 02/02/2025
// 
// Description:	
// Design for a parameterized ALU
// 
//////////////////////////////////////////////////////////////////////////////////
module ALU #(
	parameter	DATA_WIDTH = 32
	)(
	input	[2: 0]				Control,
	input 	[DATA_WIDTH-1: 0]	A,
	input	[DATA_WIDTH-1: 0]	B,
	
	output reg 	[DATA_WIDTH-1: 0] 	Result
);
	
	always@(A, B, Control) begin
		Result = 32'b0;
		case (Control)
			3'b000	:	Result = A + B;
			3'b001	:	Result = A - B;
			3'b010	:	Result = A & B;
			3'b011	:	Result = A | B;
			3'b100	:	Result = A * B;
			3'b101	:	Result = (A < B) ? 32'd1 : 32'd0;
			3'b110	: 	Result = A << B;
			3'b111	:	Result = A ^ B;
			
			default	:	Result = 32'b0;
		endcase
	end

endmodule
