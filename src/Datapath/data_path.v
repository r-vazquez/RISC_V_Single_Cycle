//////////////////////////////////////////////////////////////////////////////////
// Company: ITESO
// Engineers: Roberto Vazquez
// 
// Date: 17/05/2025
// 
// Description:	
// Data path for RISC-V (Single Cycle)
// 
//////////////////////////////////////////////////////////////////////////////////
module data_path #( 
	parameter 	DATA_WIDTH = 32 
	)(
	//inputs		
    input 			clk,
    input 			rst,
    input		 	PC_Src,
    input		 	ALU_Src,
    input	[2:0] 	Imm_Src,
    input 	[2:0] 	ALU_Control,
    input 	[1:0]	Result_Src,
    input 			PC_Write,
    input 			Mem_Write,
    input 			Reg_Write,
    //outputs
	output 	[6:0] 	Op, 
    output 	[2:0] 	Funct3,
    output 		 	Funct7_5,
    output 			Zero
);

    wire	[DATA_WIDTH-1:0]	Result;
    wire	[DATA_WIDTH-1:0]	PC_Next;
    wire	[DATA_WIDTH-1:0] 	Curr_PC;
    wire	[DATA_WIDTH-1:0] 	PC_Plus4;
    wire	[DATA_WIDTH-1:0] 	PC_Target;
    wire 	[DATA_WIDTH-1:0] 	Read_Data;
    wire 	[DATA_WIDTH-1:0] 	Instr;
    wire 	[DATA_WIDTH-1:0]	Data;
    wire 	[DATA_WIDTH-1:0] 	Rd_Data1;
    wire 	[DATA_WIDTH-1:0] 	Rd_Data2;
    wire 	[DATA_WIDTH-1:0] 	SrcB_Mux_Out;
    wire 	[DATA_WIDTH-1:0] 	ALU_Result;
    wire 	[DATA_WIDTH-1:0] 	ALU_Out;
    wire 	[DATA_WIDTH-1:0] 	Imm_Ext;
    
	//Program Counter
    Register	#(	.RESET_VALUE(32'h400000)
				) 
				Program_Counter	(   .clk	(clk),
                        			.rst	(rst),
                   				    .en	    (1'b1),
             		          		.d		(PC_Next),
                		        	.q		(Curr_PC)
 				  				);

    //Add 4 to current PC
    Adder	Adder_0	(   .A			(Curr_PC),
                    	.B			(32'h0004),
                    	.Result		(PC_Plus4)
    				);

    //Add immediate to current PC
    Adder	Adder_1	(   .A			(Curr_PC),
                    	.B			(Imm_Ext),
                    	.Result		(PC_Target)
    				);

    //Next PC value
    Mux2x1	PCNext_mux	(	.sel 		(PC_Src),
                    		.I_0 		(PC_Plus4),
                    		.I_1 		(PC_Target),
                    		.mux_out	(PC_Next)
    					);

    //Instruction Memory
    Single_Port_ROM	Instr_Mem	(	.clk 		(clk),
                    				.Address 	({Curr_PC[31:22]-12'h1,Curr_PC[21:2]}),
                    				.Read_Data	(Instr)
    							);

    //Register File 
    Register_File	Reg_file	(	.clk 				(clk),
                    				.rst 				(rst),
                    				.Reg_Write 			(Reg_Write),
                    				.Read_Register_1 	(Instr[19:15]),
                    				.Read_Register_2	(Instr[24:20]),
                    				.Write_Register		(Instr[11:7]),
                    				.Write_Data 		(Result),
                    				.Read_Data_1 		(Rd_Data1),
                    				.Read_Data_2 		(Rd_Data2)
    							);
	
	//Sign Extend - REVIEW
    Imm_Generator	Imm_Gen	(	.ImmSrc(Imm_Src),
                    			.in (Instr[31:7]),
                    			.out (Imm_Ext)
    						);

	//Muxing B value for ALU input
    Mux2x1	SrcB_Mux	(	.sel 		(ALU_Src),
                    		.I_0 		(Rd_Data2),
                    		.I_1 		(Imm_Ext),
                    		.mux_out 	(SrcB_Mux_Out)
    					);

    //
    ALU	ALU_0	(   .A			(Rd_Data1),
                    .B			(SrcB_Mux_Out),
                    .Control	(ALU_Control),
                    .Result		(ALU_Result)
    			);

	//Data Memory
    Single_Port_RAM	Data_Mem	(	.clk 			(clk),
                    				.Write_Enable	(Mem_Write),
   				                 	.Write_Data 	(Rd_Data2),
                			    	.Address 		({2'b0,ALU_Result[31:16]-16'h1001,ALU_Result[15:2]}),
              				      	.Read_Data 		(Read_Data)
    							);
	
	//Muxing result data 
    Mux4x1	Result_Mux	(	.sel 		(Result_Src),
                    		.I_0 		(ALU_Result),
                   		 	.I_1 		(Read_Data),
                    		.I_2 		(PC_Plus4),
                    		.I_3 		(PC_Target),
                    		.mux_out	(Result)
				    	);

    assign Op = Instr[6:0];
    assign Funct3 = Instr[14:12];
    assign Funct7_5 = Instr[30];
    assign Zero = ~|ALU_Result;

endmodule
