transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/altera/90sp2/quartus/Lab4/CA.vhd}
vcom -93 -work work {C:/altera/90sp2/quartus/Lab4/RNG_64.vhd}
vcom -93 -work work {C:/altera/90sp2/quartus/Lab4/Modulo_Circuit.vhd}
vcom -93 -work work {C:/altera/90sp2/quartus/Lab4/Die_Register.vhd}
vcom -93 -work work {C:/altera/90sp2/quartus/Lab4/HW4_top.vhd}

vcom -93 -work work {C:/altera/90sp2/quartus/Lab4/tb_HW4_top.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L stratixii -L rtl_work -L work -voptargs="+acc" tb_HW4_top

add wave *
view structure
view signals
run 1 ms
