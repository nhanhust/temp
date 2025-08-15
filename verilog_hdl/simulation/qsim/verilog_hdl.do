onerror {exit -code 1}
vlib work
vlog -work work verilog_hdl.vo
vlog -work work top_module.vwf.vt
vsim -novopt -c -t 1ps -L maxii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.top_module_vlg_vec_tst -voptargs="+acc"
vcd file -direction verilog_hdl.msim.vcd
vcd add -internal top_module_vlg_vec_tst/*
vcd add -internal top_module_vlg_vec_tst/i1/*
run -all
quit -f
