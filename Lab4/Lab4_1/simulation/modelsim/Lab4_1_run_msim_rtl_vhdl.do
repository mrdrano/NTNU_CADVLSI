transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/altera/90sp2/quartus/Lab4_1/CA.vhd}
vcom -93 -work work {C:/altera/90sp2/quartus/Lab4_1/RNG_64.vhd}

vcom -93 -work work {C:/altera/90sp2/quartus/Lab4_1/tb_RNG_64.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L stratixii -L rtl_work -L work -voptargs="+acc" tb_RNG_64

add wave *
view structure
view signals
run 1 us
