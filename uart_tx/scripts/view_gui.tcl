set plat "/opt/orfs/flow/platforms/sky130hd"
set build "/mnt/c/Users/surya/Documents/learn_asic/uart_tx/build"

read_lef     "$plat/lef/sky130_fd_sc_hd.tlef"
read_lef     "$plat/lef/sky130_fd_sc_hd_merged.lef"
read_liberty "$plat/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
read_def     "$build/uart_tx.def"
read_sdc     "/mnt/c/Users/surya/Documents/learn_asic/uart_tx/constraint.sdc"
