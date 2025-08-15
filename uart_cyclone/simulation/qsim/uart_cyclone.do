onerror {exit -code 1}
vlib work
vlog -work work uart_cyclone.vo
vlog -work work Waveform.vwf.vt
vsim -novopt -c -t 1ps -L cycloneiv_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.baud_rate_generator_vlg_vec_tst -voptargs="+acc"
vcd file -direction uart_cyclone.msim.vcd
vcd add -internal baud_rate_generator_vlg_vec_tst/*
vcd add -internal baud_rate_generator_vlg_vec_tst/i1/*
run -all
quit -f
