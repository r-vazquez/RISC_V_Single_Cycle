# Wave setup for the RISC-V single-cycle CPU.
# Sourced by run.do, or on its own:   do wave.do

onerror {resume}
quietly WaveActivateNextPane {} 0

set TB  /RISC_V_Single_Cycle_TB
set DP  $TB/DUT/Data_Path
set CU  $TB/DUT/Ctrl_Unit
set RF  $DP/Reg_file
set DM  $DP/Data_Mem

# -----------------------------------------------------------------------------
add wave -noupdate -divider {Clock / Reset}
add wave -noupdate $TB/clk_tb
add wave -noupdate $TB/rst_tb

# -----------------------------------------------------------------------------
add wave -noupdate -divider {Program flow}
add wave -noupdate -radix hexadecimal $DP/Curr_PC
add wave -noupdate -radix hexadecimal $DP/Instr
add wave -noupdate $CU/PC_Src
add wave -noupdate -radix hexadecimal $DP/PC_Plus4
add wave -noupdate -radix hexadecimal $DP/PC_Target
add wave -noupdate -radix hexadecimal $DP/PC_Next

# -----------------------------------------------------------------------------
add wave -noupdate -divider {Decode / control}
add wave -noupdate -radix binary $DP/Op
add wave -noupdate -radix binary $DP/Funct3
add wave -noupdate $DP/Funct7_5
add wave -noupdate -radix binary $CU/Control_Signals/control_bus
add wave -noupdate $CU/Reg_Write
add wave -noupdate $CU/Mem_Write
add wave -noupdate $CU/ALU_Src
add wave -noupdate -radix binary $CU/Result_Src
add wave -noupdate -radix binary $CU/Imm_Src
add wave -noupdate -radix binary $CU/ALU_Control
add wave -noupdate $CU/Branch
add wave -noupdate $CU/Jump
add wave -noupdate -radix binary $CU/ALU_Op

# -----------------------------------------------------------------------------
add wave -noupdate -divider {ALU / compare}
add wave -noupdate -radix unsigned    $DP/Rd_Data1
add wave -noupdate -radix unsigned    $DP/Rd_Data2
add wave -noupdate -radix hexadecimal $DP/Imm_Ext
add wave -noupdate -radix hexadecimal $DP/SrcB_Mux_Out
add wave -noupdate -radix hexadecimal $DP/ALU_Result
add wave -noupdate $DP/Zero

# -----------------------------------------------------------------------------
# The algorithm itself: pointer, end pointer, running minimum, candidate, flag
add wave -noupdate -divider {Algorithm registers}
add wave -noupdate -radix hexadecimal -label {s0  ptr}     $RF/s0_fp/q
add wave -noupdate -radix hexadecimal -label {s1  end}     $RF/s1/q
add wave -noupdate -radix unsigned    -label {s2  MINIMUM} $RF/s2/q
add wave -noupdate -radix unsigned    -label {s3  candidate} $RF/s3/q
add wave -noupdate -radix unsigned    -label {s4  slt flag}  $RF/s4/q

# -----------------------------------------------------------------------------
add wave -noupdate -divider {Data memory}
add wave -noupdate -radix unsigned    $DM/Address
add wave -noupdate $DM/Write_Enable
add wave -noupdate -radix unsigned    $DM/Write_Data
add wave -noupdate -radix unsigned    $DM/Read_Data
add wave -noupdate -radix unsigned -label {RESULT  ram\[10\]} {/RISC_V_Single_Cycle_TB/DUT/Data_Path/Data_Mem/ram[10]}
add wave -noupdate -radix unsigned -label {input data} $DM/ram

# -----------------------------------------------------------------------------
configure wave -namecolwidth 190
configure wave -valuecolwidth 110
configure wave -timelineunits ns
configure wave -signalnamewidth 1
update
WaveRestoreZoom {0 ns} {260 ns}
