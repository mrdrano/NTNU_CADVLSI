transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {Lab4.vo}

vcom -93 -work work {C:/altera/90sp2/quartus/Lab4/tb_HW4_top.vhd}

vsim -t 1ps +transport_int_delays +transport_path_delays -L stratixii_ver -L gate_work -L work -voptargs="+acc" tb_HW4_top

add wave *
view structure
view signals
run 1 ms
