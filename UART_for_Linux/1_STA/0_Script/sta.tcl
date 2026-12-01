# Open Synthesized Checkpoint
open_checkpoint ./1_Input/ass_uart_slave_synth.dcp

# Optional: Uncomment below for Post-Implementation (P&R) timing
#opt_design
#place_design
#route_design

# Static Timing Analysis (STA) Reports
check_timing          -file ./2_Output/check_timing.rpt
report_timing_summary -delay_type min_max -file ./2_Output/sta_timing_summary.rpt
report_timing         -max_paths 10 -file ./2_Output/sta_worst_paths.rpt

# Export Netlist & SDF for Timing Simulation
write_verilog -mode timesim -nolib -sdf_anno false -force ./2_Output/ass_uart_slave_timesim.v
write_sdf     -process_corner slow -force ./2_Output/ass_uart_slave_timesim.sdf

# Archive Reports & Constraints with Timestamp
set timestamp  [clock format [clock seconds] -format "%Y%m%d_%H%M%S"]
set tag        [expr {$argc > 0 ? "_[lindex $argv 0]" : ""}]
set report_dir "./3_Report/${timestamp}${tag}"
file mkdir $report_dir
file copy -force {*}[glob ./2_Output/*.rpt] $report_dir
write_xdc -force ${report_dir}/ass_uart_slave.xdc
