# UART Transmitter (`uart_tx`) — RTL to GDSII (SkyWater 130nm)

An 8N1 UART Transmitter ASIC designed from scratch in Verilog and taken through the complete open-source RTL-to-GDSII flow on **SkyWater 130nm (`sky130hd`)**.

![UART TX OpenROAD Layout](uart_tx/docs/layout_openroad.jpg)

## Architecture

- **Protocol:** 8N1 UART (1 Start bit `0`, 8 Data bits LSB-first, 1 Stop bit `1`), parameterized `CLKS_PER_BIT = 16`
- **FSM States:** `STATE_IDLE` → `STATE_START` → `STATE_DATA` → `STATE_STOP`
- **Ports:** `clk`, `rst_n` (active-low), `tx_start`, `tx_data[7:0]`, `tx`, `tx_busy`

## PPA & Signoff Summary (`sky130_fd_sc_hd`, `100 MHz`)

| Metric | Result |
| :--- | :--- |
| **Target Clock** | `10.0 ns` (`100 MHz`) |
| **Timing (WNS / TNS)** | `0.00 ns` / `0.00 ns` |
| **Synthesized Cell Area (Yosys)** | `760.73 µm²` (`65` cells: `18` FFs + `47` combinational) |
| **Post-CTS Design Area (OpenROAD)** | `818 µm²` (`46%` core utilization, `51.61 × 51.61 µm` die) |
| **Total Power** | `114 µW` (`65.7%` sequential, `32.9%` clock, `1.4%` combinational) |
| **Detailed Routing Wirelength** | `1,414 µm` (`519` vias across `li1`, `met1`, `met2`, `met3`) |
| **DRC Violations** | `0` |

## Repository Structure

```text
├── uart_tx/
│   ├── src/uart_tx.v          # Synthesizable UART TX RTL
│   ├── tb/uart_tx_tb.v        # Self-checking Icarus Verilog testbench
│   ├── constraint.sdc         # 100 MHz SDC timing constraints
│   ├── scripts/
│   │   ├── synth.ys           # Yosys synthesis script (sky130hd)
│   │   ├── pnr.tcl            # OpenROAD Place & Route script
│   │   └── view_gui.tcl       # OpenROAD GUI loader
│   ├── build/                 # Netlists, DEF, DRC report, logs, final GDSII
│   └── docs/                  # Layout screenshots
└── my_uart_tx/                # Ground-up building blocks (baud_counter, shift_reg)
```

## Reproducing the Flow (Ubuntu WSL)

1. **RTL Simulation (`iverilog`):**
   ```bash
   cd uart_tx
   iverilog -o sim.vvp src/uart_tx.v tb/uart_tx_tb.v
   vvp sim.vvp
   ```

2. **Logic Synthesis (`Yosys`):**
   ```bash
   yosys -s uart_tx/scripts/synth.ys
   ```

3. **Place & Route (`OpenROAD`):**
   ```bash
   openroad -exit uart_tx/scripts/pnr.tcl
   ```

4. **GDSII Export & Inspection (`KLayout`):**
   ```bash
   cp /opt/orfs/flow/platforms/sky130hd/lef/sky130_fd_sc_hd_merged.lef uart_tx/build/merged.lef
   klayout -zz -rd design_name=uart_tx \
     -rd in_def=uart_tx/build/uart_tx.def \
     -rd in_files=/opt/orfs/flow/platforms/sky130hd/gds/sky130_fd_sc_hd.gds \
     -rd tech_file=/opt/orfs/flow/platforms/sky130hd/sky130hd.lyt \
     -rd layer_map= -rd seal_file= \
     -rd out_file=uart_tx/build/uart_tx.gds \
     -r /opt/orfs/flow/util/def2stream.py
   ```
