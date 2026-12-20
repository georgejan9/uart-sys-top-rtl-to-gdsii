
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

######################### Formality Setup File ###########################

set synopsys_auto_setup true

set_svf "../../DFT/$top_module.svf"


set SSLIB "/home/ICer/Labs/George_Jan_System_Backend/std_cells/libs/scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "/home/ICer/Labs/George_Jan_System_Backend/std_cells/libs/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "/home/ICer/Labs/George_Jan_System_Backend/std_cells/libs/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

######################### Reference Container ############################

## Read Reference technology libraries
read_verilog -container Ref [list /home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/ALU/ALU.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/ASYNC_FIFO/DF_SYNC.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/ASYNC_FIFO/FIFO_MEM_CNTRL.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/ASYNC_FIFO/binary2gray_encoder.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/ASYNC_FIFO/FIFO_RD.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/ASYNC_FIFO/FIFO_WR.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/ASYNC_FIFO/ASYNC_FIFO.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/CLKDIV_MUX/prescale_mux.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/Clock_Divider/Integer_Clock_Divider.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/Clock_Gating/CLK_GATE.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/DATA_SYNC/Multi_Flip_Flop.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/DATA_SYNC/Pulse_Gen_DS.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/DATA_SYNC/DATA_SYNC.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/PULSE_GEN/PULSE_GEN.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/RST_SYNC/RST_SYNC.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/RegFile/regfile.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/SYS_CTRL/SYS_CTRL.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/FSM_RX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/data_sampling.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/deserializer.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/edge_bit_counter.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/parity_check.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/stop_check.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/str_check.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_RX/UART_RX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_TX/FSM.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_TX/MUX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_TX/PARITY.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_TX/serializer.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_TX/UART_TX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/UART/UART_TOP/UART_TOP.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL_DFT/Top/SYS_TOP.v \
]

## Read Reference Design Files
read_db -container Ref [list $SSLIB $TTLIB $FFLIB]

## set the top Reference Design 
set_reference_design SYS_TOP
set_top SYS_TOP
######################## Implementation Container #########################

## Read Implementation technology libraries

read_verilog -container Imp [list /home/ICer/Labs/George_Jan_System_Backend/DFT/netlists/SYS_TOP.v]
## Read Implementation Design Files

read_db -container Imp [list $SSLIB $TTLIB $FFLIB]

## set the top Implementation Design

set_implementation_design SYS_TOP
set_top SYS_TOP
############################### Don't verify #################################

# do not verify scan in & scan out ports as a compare point as it is existed only after synthesis and not existed in the RTL

#scan in


#scan_out

set_dont_verify_points -type port Ref:/WORK/*/SO[0]
set_dont_verify_points -type port Ref:/WORK/*/SO[1]
set_dont_verify_points -type port Ref:/WORK/*/SO[2]
set_dont_verify_points -type port Ref:/WORK/*/SO[3]

set_dont_verify_points -type port Imp:/WORK/*/SO[0]
set_dont_verify_points -type port Imp:/WORK/*/SO[1]
set_dont_verify_points -type port Imp:/WORK/*/SO[2]
set_dont_verify_points -type port Ref:/WORK/*/SO[3]
############################### constants #####################################

# all atpg enable(test_mode, scan_enable) are zero during formal compare

#test_mode
set_constant Ref:/WORK/*/test_mode 0
set_constant Imp:/WORK/*/test_mode 0

#scan_enable

set_constant Ref:/WORK/*/SE 0
set_constant Imp:/WORK/*/SE 0

########################### matching Compare points ##########################

match

################################# verify #####################################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

report_passing_points > "reports/passing_points.rpt"
report_failing_points > "reports/failing_points.rpt"
report_aborted_points > "reports/aborted_points.rpt"
report_unverified_points > "reports/unverified_points.rpt"


start_gui
