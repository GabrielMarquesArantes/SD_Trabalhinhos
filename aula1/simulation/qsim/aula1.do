onerror {exit -code 1}
vlib work
vlog -work work aula1.vo
vlog -work work Waveform1.vwf.vt
vsim -novopt -c -t 1ps -L cyclonev_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate_ver -L altera_lnsim_ver work.aula1_vlg_vec_tst
vcd file -direction aula1.msim.vcd
vcd add -internal aula1_vlg_vec_tst/*
vcd add -internal aula1_vlg_vec_tst/i1/*
proc simTimestamp {} {
    echo "Simulation time: $::now ps"
    if { [string equal running [runStatus]] } {
        after 2500 simTimestamp
    }
}
after 2500 simTimestamp
run -all
quit -f
