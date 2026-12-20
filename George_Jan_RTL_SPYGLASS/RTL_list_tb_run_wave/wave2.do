onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /SYS_TOP_tb/RX_IN
add wave -noupdate /SYS_TOP_tb/REF_CLK
add wave -noupdate /SYS_TOP_tb/RST
add wave -noupdate /SYS_TOP_tb/UART_CLK
add wave -noupdate /SYS_TOP_tb/TX_OUT
add wave -noupdate /SYS_TOP_tb/PARITY_ERROR
add wave -noupdate /SYS_TOP_tb/STOP_ERROR
add wave -noupdate /SYS_TOP_tb/BIT_PERIOD
add wave -noupdate /SYS_TOP_tb/pass_count
add wave -noupdate /SYS_TOP_tb/fail_count
add wave -noupdate /SYS_TOP_tb/rx_byte1
add wave -noupdate /SYS_TOP_tb/rx_byte2
add wave -noupdate /SYS_TOP_tb/status1
add wave -noupdate /SYS_TOP_tb/status2
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {381 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {1 ns}
