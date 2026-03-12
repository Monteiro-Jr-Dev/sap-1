transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {SAP1_P2_Sistemas_Embarcados.vo}

vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/Verilog {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/Verilog/top_tb.v}

vsim -t 1ps -L altera_ver -L altera_lnsim_ver -L fiftyfivenm_ver -L gate_work -L work -voptargs="+acc"  top_tb

add wave *
view structure
view signals
run -all
