# Add top-level waveforms and run simulation
set curr_wave [current_wave_config]
if { [string length $curr_wave] == 0 } {
  if { [llength [get_objects]] > 0 } {
    add_wave /
    set_property needs_save false [current_wave_config]
  }
}

run all
