
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

######################### Formality Setup File ###########################

set synopsys_auto_setup true

set_svf "../../Synthesis/$top_module.svf"


set SSLIB "/home/ICer/Labs/George_Jan_System_Backend/std_cells/libs/scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "/home/ICer/Labs/George_Jan_System_Backend/std_cells/libs/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "/home/ICer/Labs/George_Jan_System_Backend/std_cells/libs/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

######################### Reference Container ############################

## Read Reference technology libraries

read_verilog -container Ref [list /home/ICer/Labs/George_Jan_System_Backend/RTL/ALU/ALU.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/ASYNC_FIFO/DF_SYNC.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/ASYNC_FIFO/FIFO_MEM_CNTRL.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/ASYNC_FIFO/binary2gray_encoder.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/ASYNC_FIFO/FIFO_RD.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/ASYNC_FIFO/FIFO_WR.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/ASYNC_FIFO/ASYNC_FIFO.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/CLKDIV_MUX/prescale_mux.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/Clock_Divider/Integer_Clock_Divider.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/Clock_Gating/CLK_GATE.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/DATA_SYNC/Multi_Flip_Flop.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/DATA_SYNC/Pulse_Gen_DS.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/DATA_SYNC/DATA_SYNC.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/PULSE_GEN/PULSE_GEN.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/RST_SYNC/RST_SYNC.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/RegFile/regfile.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/SYS_CTRL/SYS_CTRL.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/FSM_RX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/data_sampling.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/deserializer.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/edge_bit_counter.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/parity_check.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/stop_check.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/str_check.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_RX/UART_RX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_TX/FSM.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_TX/MUX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_TX/PARITY.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_TX/serializer.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_TX/UART_TX.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/UART/UART_TOP/UART_TOP.v \
/home/ICer/Labs/George_Jan_System_Backend/RTL/Top/SYS_TOP.v \
]

## Read Reference Design Files
read_db -container Ref [list $SSLIB $TTLIB $FFLIB]

## set the top Reference Design 
set_reference_design SYS_TOP
set_top SYS_TOP
######################## Implementation Container #########################

## Read Implementation technology libraries

read_verilog -container Imp [list /home/ICer/Labs/George_Jan_System_Backend/Synthesis/netlists/SYS_TOP.v]
## Read Implementation Design Files

read_db -container Imp [list $SSLIB $TTLIB $FFLIB]

## set the top Implementation Design

set_implementation_design SYS_TOP
set_top SYS_TOP


## matching Compare points
match

## verify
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
