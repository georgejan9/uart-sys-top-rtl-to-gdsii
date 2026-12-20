vlib work
vmap work

# Compile Standard Cell Library
vlog -sv /home/ICer/Labs/George_Jan_System_Backend/GLS/std_cells/tsmc13_m.v

# Compile Gate-Level Netlist
vlog -sv /home/ICer/Labs/George_Jan_System_Backend/pnr/export/SYS_TOP.v

# Compile Testbench
vlog -sv tb_sys_top.v

# Start Simulation
vsim -t 1ps -sdfmax "/tb_sys_top/dut=/home/ICer/Labs/George_Jan_System_Backend/GLS/sim/SYS_TOP.sdf" -sdfnoerror work.tb_sys_top

# Load waveform 
do wave.do

# Run
run -all
