# NTNU CAD VLSI Coursework (Lab 1 – Lab 4)

Hardware design and RTL implementation coursework for **CAD VLSI** at **National Taiwan Normal University (NTNU)**.

This repository covers Lab 1 through Lab 4, progressing from combinational datapath design and sequential register pipelines to a finite-state machine (FSM) dual-port RAM controller and a 64-bit Cellular Automata (CA) pseudo-random number generator / die-tossing circuit (implemented in both VHDL and Verilog HDL).

---

## Development & Simulation Environment

- **EDA Synthesis Tool**: Altera Quartus II 9.0 SP2 Web Edition (Target Device Family: Stratix II)
- **Simulation Tools**:
  - Quartus II Vector Waveform Simulator (`.vwf`, used in Lab 1 – Lab 3)
  - ModelSim-Altera (Testbench simulation, used in Lab 4)
- **Hardware Description Languages**: VHDL (Lab 1 – Lab 4), Verilog HDL (Lab 4 reference implementation)

---

## Repository Structure

```text
NTNU_CADVLSI/
├── Lab1/                      # Combinational ALU with ID verification
│   └── Lab1/                  # Quartus project & VHDL source (Lab1_VHDL.vhd)
├── Lab2/                      # Sequential shift-register frontend + Lab1 ALU
│   └── Lab2_M11415040_蔡劭威/  # Quartus project & VHDL source (VHDL_Lab2.vhd)
├── Lab3/                      # 17-state FSM controller & 2-port RAM system
│   └── Lab3/                  # Quartus project & VHDL source (HW3_top.vhd)
└── Lab4/                      # 64-bit CA RNG & die-tossing circuit
    ├── Lab4/                  # Full VHDL system (HW4_top.vhd + tb_HW4_top.vhd)
    ├── Lab4_1/                # VHDL RNG_64 sequence export testbench (output_data.txt)
    ├── Lab4_verilog/          # Full Verilog reference implementation (HW4_top.v)
    └── Lab4_verilog1/         # Verilog RNG_64 sequence export testbench (output_data.txt)
```

> Each `Lab1/`–`Lab4/` directory also includes its corresponding PDF lab report.

---

## Lab Descriptions

### Lab 1 — Combinational ALU (`Lab1_VHDL.vhd`)
- **Inputs**: `A` (17-bit ID verification code), `B` (4-bit), `C` (4-bit), `D` (2-bit operation select)
- **Output**: `Y` (4-bit)
- **Behavior**: When `A` matches the predefined ID constant, the unit executes the operation selected by `D` (otherwise outputs `"0000"`):

  | `D` | Operation |
  | :---: | :--- |
  | `"00"` | Unsigned minimum (`min(B, C)`) |
  | `"01"` | Bitwise AND (`B and C`) |
  | `"10"` | 4-bit unsigned addition (`B + C`) |
  | `"11"` | 1-bit rotate left on `B` (`B(2 downto 0) & B(3)`) |

### Lab 2 — Sequential Shift-Register Datapath (`VHDL_Lab2.vhd`)
- Adds rising-edge-triggered input registers driven by `clk` in front of the Lab 1 combinational ALU:
  - `Reg_1` and `Reg_2` form a two-stage shift register capturing the current and previous cycles of `D_in`.
  - `Reg_3` latches the 17-bit `ID` input.
- Connects the registered signals to the `VHDL_Lab1` module to compute output `Y`.

### Lab 3 — FSM Controller & Dual-Port RAM (`HW3_top.vhd`)
- **`Controller_HW3.vhd`**: 17-state finite-state machine (`IDLE`, `WSTATE1`–`WSTATE8`, `RSTATE1`–`RSTATE8`). Upon valid `ID` verification, responds to `Write` (higher priority) or `Read` by sequencing through all 8 addresses (`000`–`111`) with corresponding write/read enables.
- **`RAM_2port.vhd`**: 8 × 8-bit synchronous dual-port RAM performing clocked writes (`W_En`) and reads (`R_En`).
- **`HW3_top.vhd`**: Top-level structural integration exposing `R_Addr_dbg`, `W_Addr_dbg`, `W_En_dbg`, and `R_En_dbg` debug ports for waveform inspection.

### Lab 4 — 64-bit Cellular Automata RNG & Die-Tossing Circuit (VHDL & Verilog)
- **`CA.vhd` / `CA.v`**: Single Cellular Automaton cell (4-input LUT + D flip-flop); loads initial seed bit `init` when `sel = 0` and evolves according to the CA rule when `sel = 1`.
- **`RNG_64.vhd` / `RNG_64.v`**: 64-cell ring-connected CA array (neighborhood offsets `d = 0, -1, +2, +1`) forming a 64-bit pseudo-random number generator.
- **`Modulo_Circuit.vhd` / `Modulo_Circuit.v`**: Computes `rng_in mod 6` to produce a 3-bit die value (`0`–`5`).
- **`Die_Register.vhd` / `Die_Register.v`**: Enable-controlled 3-bit output register latching `tossing_results` when `en = 1`.
- **`HW4_top.vhd` / `HW4_top.v`**: Top-level integration with debug outputs (`rng_out_dbg` and `mod_result_dbg`).

---

## Usage & Simulation

### 1. Clone the Repository
```bash
git clone https://github.com/mrdrano/NTNU_CADVLSI.git
cd NTNU_CADVLSI
```

### 2. Open & Compile in Quartus II (Lab 1 – Lab 4)
1. Launch **Quartus II** and select `File -> Open Project...`.
2. Open the target `.qpf` project file:
   - **Lab 1**: `Lab1/Lab1/Lab1.qpf`
   - **Lab 2**: `Lab2/Lab2_M11415040_蔡劭威/Lab1.qpf`
   - **Lab 3**: `Lab3/Lab3/Lab3.qpf`
   - **Lab 4 (VHDL)**: `Lab4/Lab4/Lab4.qpf` (or `Lab4/Lab4_1/Lab4_1.qpf`)
   - **Lab 4 (Verilog)**: `Lab4/Lab4_verilog/Lab4_verilog.qpf` (or `Lab4/Lab4_verilog1/Lab4_verilog1.qpf`)
3. Select `Processing -> Start Compilation` to synthesize and compile the design.

> **Path Note**: Quartus II 9.0 and ModelSim have limited support for non-ASCII file paths. If compilation or simulation fails under `Lab2/Lab2_M11415040_蔡劭威/`, copy or rename that subfolder to an ASCII-only path (e.g., `Lab2/Lab2/`) before opening it.

### 3. Waveform Simulation (Lab 1 – Lab 3: Quartus II Simulator)
1. Open the corresponding Vector Waveform File (`Lab1.vwf` or `Lab3.vwf`) within the project.
2. Run `Processing -> Start Simulation` to inspect input stimuli and output waveforms.

### 4. Testbench Simulation (Lab 4: ModelSim-Altera)

#### Option A: Via Quartus NativeLink (Recommended)
1. Open `Lab4/Lab4/Lab4.qpf` (or `Lab4_1.qpf` / `Lab4_verilog1.qpf`) in Quartus II and compile the project.
2. Select `Tools -> Run Simulation Tool -> RTL Simulation` to automatically launch ModelSim with the configured testbench.

#### Option B: Direct ModelSim Command-Line Flow
- **Full VHDL System** (from `Lab4/Lab4/`):
  ```tcl
  vlib work
  vcom CA.vhd RNG_64.vhd Modulo_Circuit.vhd Die_Register.vhd HW4_top.vhd tb_HW4_top.vhd
  vsim work.tb_HW4_top
  add wave *
  run 1000 ns
  ```
- **Verilog 64-bit RNG Export Test** (from `Lab4/Lab4_verilog1/`):
  ```tcl
  vlib work
  vlog CA.v RNG_64.v tb_RNG_64.v
  vsim work.tb_RNG_64
  add wave *
  run 2200 ns
  ```
  Running `tb_RNG_64` generates `output_data.txt` in the simulation directory containing the 64-bit random sequence.
