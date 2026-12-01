###################################################################
# Xilinx Design Constraints (XDC) for ass_uart_slave
# Experiment: Tighter (Over-Constrained) Timing Comparison
###################################################################

# -----------------------------------------------------------------
# 1. Primary Clock Definition (Tightened for Optimization Comparison)
#    - Actual HW Spec : 40 MHz (Period: 25.000 ns)
#    - Over-Constraint: 100 MHz (Period: 10.000 ns) to push synthesis
#      optimization and compare LUT count / logic levels / path delay
# -----------------------------------------------------------------
# create_clock -name clk -period 25.000 -waveform {0.000 12.500} [get_ports clk]
create_clock -name clk -period 10.000 -waveform {0.000 5.000} [get_ports clk]
set_input_jitter [get_clocks clk] 0.200
set_clock_uncertainty -setup 0.500 [get_clocks clk]

# -----------------------------------------------------------------
# 2. Asynchronous & Static Input Constraints
# -----------------------------------------------------------------
# (1) UART RX Input (ser_in): Tightened from 10.000 ns to 5.000 ns
set_input_delay -clock clk 0.000 [get_ports ser_in]
set_max_delay -datapath_only -from [get_ports ser_in] -to [all_registers] 5.000
set_property ASYNC_REG TRUE [get_cells -hier -filter {NAME =~ *detection_reg*}]

# (2) Active-Low Asynchronous Reset (rstb):
set_input_delay -clock clk 0.000 [get_ports rstb]
set_false_path -from [get_ports rstb]

# (3) Static Device Address Inputs (dev_adr):
set_input_delay -clock clk 0.000 [get_ports {dev_adr[*]}]
set_false_path -from [get_ports {dev_adr[*]}]

# -----------------------------------------------------------------
# 3. Asynchronous / Low-Speed Output Constraints
# -----------------------------------------------------------------
# Tightened from 10.000 ns to 6.000 ns (OBUF + FDPE delay ~4.57 ns)
set_output_delay -clock clk 0.000 [get_ports ser_out]
set_max_delay -datapath_only -from [all_registers] -to [get_ports ser_out] 6.000
set_property IOB TRUE [get_ports ser_out]

# -----------------------------------------------------------------
# 4. Electrical and Physical I/O Properties (FPGA Specific)
# -----------------------------------------------------------------
set_property IOSTANDARD LVCMOS33 [get_ports {clk rstb ser_in ser_out dev_adr[*]}]
set_property SLEW SLOW [get_ports ser_out]
set_property DRIVE 8   [get_ports ser_out]

# set_property PACKAGE_PIN H16 [get_ports clk]
# set_property PACKAGE_PIN D19 [get_ports rstb]
# set_property PACKAGE_PIN Y18 [get_ports ser_in]
# set_property PACKAGE_PIN Y19 [get_ports ser_out]
