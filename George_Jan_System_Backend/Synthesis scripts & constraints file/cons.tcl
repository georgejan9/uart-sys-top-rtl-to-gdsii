
####################################################################################
# Constraints
# ----------------------------------------------------------------------------
#
# 0. Design Compiler variables
#
# 1. Master Clock Definitions
#
# 2. Generated Clock Definitions
#
# 3. Clock Uncertainties
#
# 4. Clock Latencies 
#
# 5. Clock Relationships
#
# 6. #set input/output delay on ports
#
# 7. Driving cells
#
# 8. Output load

####################################################################################
           #########################################################
                  #### Section 0 : DC Variables ####
           #########################################################
#################################################################################### 

# Prevent assign statements in the generated netlist (must be applied before compile command)
set_fix_multiple_port_nets -all -buffer_constants -feedthroughs

####################################################################################
           #########################################################
                  #### Section 1 : Clock Definition ####
           #########################################################
#################################################################################### 
# 1. Master Clock Definitions 
# 2. Generated Clock Definitions
# 3. Clock Latencies
# 4. Clock Uncertainties
# 4. Clock Transitions
####################################################################################

#1. Master Clocks
set REF_CLK_NAME REF_CLK_NAME
set REF_CLK_PER 20
set REF_CLK_SETUP_SKEW 0.2
set REF_CLK_HOLD_SKEW 0.1
set REF_CLK_LAT 0
set REF_CLK_RISE 0.05
set REF_CLK_FALL 0.05


create_clock -name $REF_CLK_NAME -period $REF_CLK_PER -waveform "0 [expr $REF_CLK_PER/2]" [get_ports REF_CLK]
set_clock_uncertainty -setup $REF_CLK_SETUP_SKEW [get_clocks $REF_CLK_NAME]
set_clock_uncertainty -hold $REF_CLK_HOLD_SKEW  [get_clocks $REF_CLK_NAME]
set_clock_transition -rise $REF_CLK_RISE  [get_clocks $REF_CLK_NAME]
set_clock_transition -fall $REF_CLK_FALL  [get_clocks $REF_CLK_NAME]
set_clock_latency $REF_CLK_LAT [get_clocks $REF_CLK_NAME]


set UART_CLK_NAME UART_CLK_NAME
set UART_CLK_PER 271.2674
set UART_CLK_SETUP_SKEW 0.2
set UART_CLK_HOLD_SKEW 0.1
set UART_CLK_LAT 0
set UART_CLK_RISE 0.05
set UART_CLK_FALL 0.05
set UART_TX_CLK_PER [expr $UART_CLK_PER * 32]
set UART_RX_CLK_PER [expr $UART_CLK_PER * 1]

create_clock -name $UART_CLK_NAME -period $UART_CLK_PER -waveform "0 [expr $UART_CLK_PER/2]" [get_ports UART_CLK]
set_clock_uncertainty -setup $UART_CLK_SETUP_SKEW [get_clocks $UART_CLK_NAME]
set_clock_uncertainty -hold $UART_CLK_HOLD_SKEW  [get_clocks $UART_CLK_NAME]
set_clock_transition -rise $UART_CLK_RISE  [get_clocks $UART_CLK_NAME]
set_clock_transition -fall $UART_CLK_FALL  [get_clocks $UART_CLK_NAME]
set_clock_latency $UART_CLK_LAT [get_clocks $UART_CLK_NAME]
#2. Generated clocks

create_generated_clock -master_clock $UART_CLK_NAME -source [get_ports UART_CLK] \
                       -name "RX_CLK" [get_pins Integer_Clock_Divider_inst_1/o_div_clk] \
                       -divide_by 1
set_clock_uncertainty -setup $UART_CLK_SETUP_SKEW [get_clocks RX_CLK]
set_clock_uncertainty -hold $UART_CLK_HOLD_SKEW  [get_clocks RX_CLK]


create_generated_clock -master_clock $UART_CLK_NAME -source [get_ports UART_CLK] \
                       -name "TX_CLK" [get_pins Integer_Clock_Divider_inst_2/o_div_clk] \
                       -divide_by 32
set_clock_uncertainty -setup $UART_CLK_SETUP_SKEW [get_clocks TX_CLK]
set_clock_uncertainty -hold $UART_CLK_HOLD_SKEW  [get_clocks TX_CLK]

create_generated_clock -master_clock $REF_CLK_NAME -source [get_ports REF_CLK] \
                       -name "ALU_CLK" [get_pins CLK_GATE_inst/GATED_CLK] \
                       -divide_by 1
set_clock_uncertainty -setup $UART_CLK_SETUP_SKEW [get_clocks ALU_CLK]
set_clock_uncertainty -hold $UART_CLK_HOLD_SKEW  [get_clocks ALU_CLK]


set_dont_touch_network [get_clocks {REF_CLK_NAME UART_CLK_NAME RX_CLK TX_CLK ALU_CLK}]
set_dont_touch_network [get_ports RST]
####################################################################################
           #########################################################
             #### Section 2 : Clocks Relationship ####
           #########################################################
####################################################################################

set_clock_groups -asynchronous -group "REF_CLK_NAME ALU_CLK" -group "UART_CLK_NAME RX_CLK TX_CLK"


####################################################################################
           #########################################################
             #### Section 3 : set input/output delay on ports ####
           #########################################################
####################################################################################

set IN_delay  [expr 0.2*$UART_RX_CLK_PER]
set OUT_delay [expr 0.2*$UART_TX_CLK_PER]
set RX_OUT_delay [expr 0.2*$UART_RX_CLK_PER]
#Constrain Input Paths
set_input_delay $IN_delay -clock RX_CLK [get_port RX_IN]

#Constrain Output Paths
set_output_delay $OUT_delay    -clock TX_CLK [get_port TX_OUT]
set_output_delay $RX_OUT_delay -clock RX_CLK [get_port PARITY_ERROR]
set_output_delay $RX_OUT_delay -clock RX_CLK [get_port STOP_ERROR]

####################################################################################
           #########################################################
                  #### Section 4 : Driving cells ####
           #########################################################
####################################################################################
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port RX_IN]


####################################################################################
           #########################################################
                  #### Section 5 : Output load ####
           #########################################################
####################################################################################
set_load 0.1 [get_port TX_OUT]
set_load 0.1 [get_port PARITY_ERROR]
set_load 0.1 [get_port STOP_ERROR]

####################################################################################
           #########################################################
                 #### Section 6 : Operating Condition ####
           #########################################################
####################################################################################

# Define the Worst Library for Max(#setup) analysis
# Define the Best Library for Min(hold) analysis

set_operating_conditions -min_library "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -min "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -max_library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" -max "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c"

####################################################################################
           #########################################################
                  #### Section 7 : wireload Model ####
           #########################################################
####################################################################################

#NO WIRE LOAD MODEL AS IT DELAY VALUES ARE NOT REAL AND VERY LARGE COMPARE TO REAL DELAYS
####################################################################################
           #########################################################
                  #### Section 8 : premapped cells ####
           #########################################################
####################################################################################

set_dont_touch [get_cells CLK_GATE_inst/U0_TLATNCAX12M]
####################################################################################

