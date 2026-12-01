# Read Design & Constraints
read_verilog [glob ./1_Input/Design/*.v]
read_xdc ./1_Input/Constraints/ass_uart_slave.xdc

# Synthesis
synth_design -top ass_uart_slave -part xc7z020clg400-1

# Save Outputs
write_checkpoint -force ./2_Output/ass_uart_slave_synth.dcp
write_verilog    -force ./2_Output/ass_uart_slave_netlist.v
write_xdc        -force ./2_Output/ass_uart_slave_synth.xdc

# Reports
report_utilization    -file ./2_Output/synth_utilization.rpt
report_timing_summary -file ./2_Output/synth_timing_summary.rpt

# Archive Reports & Constraints with Timestamp
set timestamp  [clock format [clock seconds] -format "%Y%m%d_%H%M%S"]
set tag        [expr {$argc > 0 ? "_[lindex $argv 0]" : ""}]
set report_dir "./3_Report/${timestamp}${tag}"
file mkdir $report_dir
file copy -force {*}[glob ./2_Output/*.rpt] ./2_Output/ass_uart_slave_synth.xdc $report_dir
