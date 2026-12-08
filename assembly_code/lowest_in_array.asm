#Finds the lowest value in a data array
.text
MAIN:
	auipc s0, 0xFC10	#set the initial pointer in the data array DATA_MEM[s0 <- 0]
	addi s1, s0, 0x24 	#set the finial pointer in the data array DATA_MEM[s1 <- 36]
	lw s2, 0(s0) 		#load/read first value in the array

LOOP: 
	addi s0, s0, 4 		#update pointer for next value in the array
	lw s3, 0(s0) 		#load/read next value
	slt s4, s3, s2 		#s3 < s2? 
	beq s4, zero, DONE	#if not, let's check if we're done 
	add s2, s3, zero 	#if so, let's update s3
	
DONE:	  
	beq s0, s1, RESULT 	#check if full array has been read
	jal LOOP 		#if not, let's load/read the next value
	
RESULT:	
	sw s2, 4(s0) 		#save the lowest value in DATA_MEM[s1 + 4]

END: 
	jal END 		#complete