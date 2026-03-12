transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/somador.v}
vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/SAP1_integrado.v}
vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/registrador_instrucao.v}
vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/registrador_dados.v}
vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/controlador.v}
vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/contador_programa.v}
vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/clock.v}
vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/memoria.v}

vlog -vlog01compat -work work +incdir+C:/Users/valmi/Documents/Quartus/SAP1_P2_SE {C:/Users/valmi/Documents/Quartus/SAP1_P2_SE/SAP1_test_bench.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L fiftyfivenm_ver -L rtl_work -L work -voptargs="+acc"  SAP1_test_bench

add wave *
view structure
view signals
run -all
