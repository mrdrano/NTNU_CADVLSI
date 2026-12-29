transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/altera/90sp2/quartus/Lab4_verilog1 {C:/altera/90sp2/quartus/Lab4_verilog1/CA.v}
vlog -vlog01compat -work work +incdir+C:/altera/90sp2/quartus/Lab4_verilog1 {C:/altera/90sp2/quartus/Lab4_verilog1/RNG_64.v}

vlog -vlog01compat -work work +incdir+C:/altera/90sp2/quartus/Lab4_verilog1 {C:/altera/90sp2/quartus/Lab4_verilog1/tb_RNG_64.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L stratixii_ver -L rtl_work -L work -voptargs="+acc" tb_RNG_64

add wave *
view structure
view signals
run 1 us
