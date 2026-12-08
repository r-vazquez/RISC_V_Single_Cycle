# Build and run the RISC-V single-cycle CPU simulation.
# Launch from this directory (proj_questa), so that the ROM's relative
# $readmemh path to ../assembly_code/program.hex resolves:
#
#   do run.do

if {[file exists work]} { vdel -all }
vlib work

vlog -quiet \
    ../src/Control_Unit/Main_Decoder.v \
    ../src/Control_Unit/ALU_Decoder.v \
    ../src/Control_Unit/Control_Unit.v \
    ../src/Datapath/Register.v \
    ../src/Datapath/Decoder.v \
    ../src/Datapath/Mux2x1.v \
    ../src/Datapath/Mux4x1.v \
    ../src/Datapath/Mux32x1.v \
    ../src/Datapath/Register_File.v \
    ../src/Datapath/Imm_Generator.v \
    ../src/Datapath/Adder.v \
    ../src/Datapath/ALU.v \
    ../src/Datapath/Single_Port_ROM.v \
    ../src/Datapath/Single_Port_RAM.v \
    ../src/Datapath/data_path.v \
    ../src/RISC_V_Core.v \
    ../src/TB/RISC_V_Single_Cycle_TB.v

# +acc keeps internal nets visible to the wave window
vsim -voptargs=+acc work.RISC_V_Single_Cycle_TB

do wave.do

# The program needs 60 clocks; the store commits on the 60th rising edge at
# t = 238 ns. There is no $finish (END is a self-loop), so run a fixed window.
run 260 ns

echo "---------------------------------------------------------------"
echo "Result in DATA_MEM word 10:"
examine -radix unsigned /RISC_V_Single_Cycle_TB/DUT/Data_Path/Data_Mem/ram\[10\]
echo "---------------------------------------------------------------"
