vlib work
vlog -f sourcefile.list
vsim -voptargs=+acc work.tb_sys_top
#vsim -voptargs=+acc work.SYS_TOP_tb
do wave1.do ; # wave.do of tb_sys_top
#do wave2.do ; # wave.do of SYS_TOP_tb
run -all
exit