# OpenROAD Place & Route Script for uart_tx (SkyWater 130nm HD)
set plat "/opt/orfs/flow/platforms/sky130hd"
set build "/mnt/c/Users/surya/Documents/learn_asic/uart_tx/build"

# 1. Load Technology, Standard Cells, Netlist & Timing Constraints
read_lef     "$plat/lef/sky130_fd_sc_hd.tlef"
read_lef     "$plat/lef/sky130_fd_sc_hd_merged.lef"
read_liberty "$plat/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"

read_verilog "$build/uart_tx_synth.v"
link_design  uart_tx
read_sdc     "/mnt/c/Users/surya/Documents/learn_asic/uart_tx/constraint.sdc"
source       "$plat/setRC.tcl"

# 2. Floorplan & Power Grid
initialize_floorplan -utilization 40 -aspect_ratio 1.0 -core_space 4.0 -site unithd
source "$plat/make_tracks.tcl"
place_pins -hor_layers met3 -ver_layers met2
tapcell -distance 14 -tapcell_master "sky130_fd_sc_hd__tapvpwrvgnd_1"
source "$plat/pdn.tcl"
pdngen

# 3. Placement
global_placement -density 0.65
detailed_placement
check_placement -verbose

# 4. Clock Tree Synthesis (CTS)
clock_tree_synthesis -root_buf "sky130_fd_sc_hd__clkbuf_4" -buf_list "sky130_fd_sc_hd__clkbuf_1 sky130_fd_sc_hd__clkbuf_2 sky130_fd_sc_hd__clkbuf_4"
set_propagated_clock [all_clocks]
repair_timing
detailed_placement

# 5. Routing (Global + Detailed)
set_routing_layers -signal met1-met5 -clock met1-met5
global_route -congestion_iterations 50
detailed_route -output_drc "$build/uart_tx_drc.rpt"

# 6. Signoff Reports & Outputs
puts "\n=== FINAL TIMING (WNS / TNS) ==="
report_wns
report_tns
report_design_area
report_power

write_def     "$build/uart_tx.def"
write_verilog "$build/uart_tx_pnr.v"
exit
