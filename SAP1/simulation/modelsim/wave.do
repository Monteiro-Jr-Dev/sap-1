onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 35 -label CLOCK /SAP1_test_bench/clk
add wave -noupdate -height 35 -label BARRAMENTO -radix hexadecimal /SAP1_test_bench/barramento
add wave -noupdate -height 35 -label CONT_PROGR -radix hexadecimal -childformat {{{/SAP1_test_bench/cp_out[7]} -radix hexadecimal} {{/SAP1_test_bench/cp_out[6]} -radix hexadecimal} {{/SAP1_test_bench/cp_out[5]} -radix hexadecimal} {{/SAP1_test_bench/cp_out[4]} -radix hexadecimal} {{/SAP1_test_bench/cp_out[3]} -radix hexadecimal} {{/SAP1_test_bench/cp_out[2]} -radix hexadecimal} {{/SAP1_test_bench/cp_out[1]} -radix hexadecimal} {{/SAP1_test_bench/cp_out[0]} -radix hexadecimal}} -subitemconfig {{/SAP1_test_bench/cp_out[7]} {-height 21 -radix hexadecimal -radixshowbase 0} {/SAP1_test_bench/cp_out[6]} {-height 21 -radix hexadecimal -radixshowbase 0} {/SAP1_test_bench/cp_out[5]} {-height 21 -radix hexadecimal -radixshowbase 0} {/SAP1_test_bench/cp_out[4]} {-height 21 -radix hexadecimal -radixshowbase 0} {/SAP1_test_bench/cp_out[3]} {-height 21 -radix hexadecimal -radixshowbase 0} {/SAP1_test_bench/cp_out[2]} {-height 21 -radix hexadecimal -radixshowbase 0} {/SAP1_test_bench/cp_out[1]} {-height 21 -radix hexadecimal -radixshowbase 0} {/SAP1_test_bench/cp_out[0]} {-height 21 -radix hexadecimal -radixshowbase 0}} /SAP1_test_bench/cp_out
add wave -noupdate -height 35 -label MEMORIA -radix hexadecimal /SAP1_test_bench/mem_out
add wave -noupdate -height 35 -label REG_A -radix hexadecimal /SAP1_test_bench/reg_a_out
add wave -noupdate -height 35 -label REG_B -radix hexadecimal /SAP1_test_bench/reg_b_out
add wave -noupdate -height 35 -label SOMADOR -radix hexadecimal /SAP1_test_bench/somador_out
add wave -noupdate -height 35 -label REG_INSTRUCAO -radix hexadecimal /SAP1_test_bench/ri_out
add wave -noupdate -height 35 -label MEMORIA_ENABLE /SAP1_test_bench/mem_enable
add wave -noupdate -height 35 -label REG_A_ENABLE /SAP1_test_bench/reg_a_enable
add wave -noupdate -height 35 -label SOMADOR_ENABLE /SAP1_test_bench/somador_enable
add wave -noupdate -height 35 -label REG_INSTRUCAO_ENABLE /SAP1_test_bench/ri_enable
add wave -noupdate -height 35 -label CONT_PROGR_ENABLE /SAP1_test_bench/cp_enable
add wave -noupdate -height 35 -label CONT_PROGR_INC /SAP1_test_bench/cp_inc
add wave -noupdate -height 35 -label REM_LOAD /SAP1_test_bench/rem_load
add wave -noupdate -height 35 -label REG_INSTR_LOAD /SAP1_test_bench/ri_load
add wave -noupdate -height 35 -label REG_A_LOAD /SAP1_test_bench/reg_a_load
add wave -noupdate -height 35 -label REG_B_LOAD /SAP1_test_bench/reg_b_load
add wave -noupdate -height 35 -label CLK_IN /SAP1_test_bench/clk_in
add wave -noupdate -height 35 -label RESET /SAP1_test_bench/rst
add wave -noupdate -height 35 -label HALT /SAP1_test_bench/hlt
add wave -noupdate -height 35 -label SOMADOR_SUBTRAIR /SAP1_test_bench/somador_sub
add wave -noupdate -height 35 /SAP1_test_bench/i
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {23 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 253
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
WaveRestoreZoom {0 ps} {39 ps}
