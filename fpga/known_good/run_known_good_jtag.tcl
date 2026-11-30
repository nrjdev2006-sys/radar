set script_dir [file dirname [file normalize [info script]]]
set ps_init [file join $script_dir ps7_init.tcl]
set bitfile [file join $script_dir radar_system_wrapper.bit]
set app_elf [file join $script_dir radar_ps_app.elf]

foreach file [list $ps_init $bitfile $app_elf] {
    if {![file exists $file]} { error "Missing known-good JTAG input: $file" }
}

connect -url tcp:localhost:3121
targets -set -filter {name =~ "ARM Cortex-A9 MPCore #0"}
rst -cores
targets -set -filter {name =~ "APU"}
proc mask_delay {addr val} { after $val }
source $ps_init
ps7_init
ps7_post_config
fpga -file $bitfile
targets -set -filter {name =~ "ARM Cortex-A9 MPCore #0"}
dow $app_elf
con
puts "KNOWN_GOOD_RADAR_APP_RUNNING"
