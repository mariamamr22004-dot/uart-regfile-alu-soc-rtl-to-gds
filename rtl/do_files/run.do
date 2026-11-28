vlib work
vlog ../*/*.*v
vlog ../*/*/*.*v
vsim -voptargs="+acc" tb_SYS_TOP
do wave.do
run -all