# UART SYS_TOP: RTL to Layout

A complete ASIC design flow for **SYS_TOP**, a UART-controlled digital system, taken from RTL all the way through synthesis, DFT scan insertion, formal equivalence checking, place-and-route, and post-layout gate-level simulation.

Target library: **TSMC 0.13 µm (CL013G) standard cells**, with PVT corners SS 1.08V/125°C, TT 1.2V/25°C and FF 1.32V/-40°C.

---

## Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Command Protocol](#command-protocol)
- [Design Flow](#design-flow)
- [Repository Structure](#repository-structure)
- [Results Summary](#results-summary)
- [How to Run](#how-to-run)
- [Tools Used](#tools-used)
- [Notes](#notes)
- [Author](#author)

---

## Overview

SYS_TOP receives commands over UART, decodes them in a system controller FSM, and then reads or writes a register file or runs an ALU operation. Results are sent back over UART through an asynchronous FIFO.

The design has two clock domains (`REF_CLK` and `UART_CLK`) and so includes clock-domain-crossing (CDC) synchronizers, a clock divider with a prescale mux, and clock gating for the ALU.

**Top-level ports**

| Port | Dir | Description |
|---|---|---|
| `REF_CLK` | in | System/reference clock |
| `UART_CLK` | in | UART clock (divided internally for RX/TX) |
| `RST` | in | Asynchronous active-low reset |
| `RX_IN` | in | UART serial input |
| `TX_OUT` | out | UART serial output |
| `PARITY_ERROR` | out | RX parity error flag |
| `STOP_ERROR` | out | RX stop-bit error flag |

---

## Architecture

| Block | Description |
|---|---|
| `UART_TOP` / `UART_RX` / `UART_TX` | Full UART with parity and stop-bit checking. RX has an edge/bit counter, data sampling, deserializer, parity, start and stop checkers. TX has a serializer, parity generator and output mux. |
| `SYS_CTRL` | Main FSM that decodes UART commands and drives the register file, ALU, FIFO and clock control. |
| `regfile` | 16 x 8-bit register file. Registers 0 to 3 are exposed as dedicated outputs. |
| `ALU` | 16-bit result, selected by a 4-bit function code, with clock gating. |
| `ASYNC_FIFO` | Asynchronous FIFO with Gray-coded pointers, used to cross from the `REF_CLK` domain to the UART TX domain. |
| `DATA_SYNC` | Multi-flip-flop data synchronizer with a pulse generator (bus CDC). |
| `RST_SYNC` | Reset synchronizer, one per clock domain. |
| `Integer_Clock_Divider` + `prescale_mux` | Programmable integer clock divider for UART RX/TX clocks. |
| `CLK_GATE` | Clock gate for ALU power saving. |

---

## Command Protocol

`SYS_CTRL` decodes the first received byte (when the parity-valid flag is set):

| Command byte | Operation |
|---|---|
| `0xAA` | **Register write**: followed by address byte, then data byte |
| `0xBB` | **Register read**: followed by address byte; data returned over UART TX |
| `0xCC` | **ALU operation with operands**: operand A, operand B, then function byte |
| `0xDD` | **ALU operation without operands**: followed by function byte |

---

## Design Flow

1. **RTL design and verification**
   - Verilog RTL and two testbenches (`tb_sys_top.v`, `SYS_TOP_tb.v`)
   - ModelSim/QuestaSim scripts (`run.do`, `wave1.do`, `wave2.do`)
2. **Static RTL checks, SpyGlass**
   - Lint (RTL, functional RTL, turbo RTL, abstract)
   - CDC (setup check, abstract, verify, structural verify)
   - Clock/reset integrity and RDC checks, with waiver files
3. **Logic synthesis, Design Compiler**
   - Constraints (`cons.tcl`) and synthesis script (`syn_script.tcl`)
   - Area, timing (setup/hold), power and clock reports
4. **Post-synthesis formal verification, Formality**
   - RTL vs. synthesized netlist equivalence
5. **DFT, scan insertion**
   - Scan chains using `scan_clk`, `scan_rst`, `SE`, `SI` and `SO`
   - DFT-ready RTL modifications (see `System top after DFT Preparation changes`)
6. **Post-DFT formal verification, Formality**
   - Equivalence of the scan-inserted netlist
7. **Place and route, Cadence Encounter**
   - Floorplan, placement, clock tree synthesis (`Clock.ctstch`), routing and chip finish
   - Multi-mode setup: functional, scan and capture modes
   - Verification: antenna, connectivity and geometry (DRC) checks
8. **Post-layout verification**
   - Post-PnR Formality
   - Gate-level simulation (GLS) with SDF back-annotation against a large testbench

---

## Repository Structure

> Adjust the folder names to match how you organize the repo.

```
.
├── rtl/                                  # RTL, testbenches, simulation scripts
│   └── RTL_list_tb_run_wave/
│       ├── ALU/  ASYNC_FIFO/  CLKDIV_MUX/  Clock_Divider/  Clock_Gating/
│       ├── DATA_SYNC/  PULSE_GEN/  RegFile/  RST_SYNC/  SYS_CTRL/
│       ├── UART/ (UART_RX, UART_TX, UART_TOP)
│       ├── Top/SYS_TOP.v
│       ├── tb/                           # Testbenches
│       ├── sourcefile.list
│       └── run.do, wave1.do, wave2.do
├── spyglass/                             # SpyGlass project, SGDC, reports, waivers
├── backend/
│   ├── System top after DFT Preparation changes/
│   ├── Synthesis scripts & constraints file/   # cons.tcl, syn_script.tcl
│   ├── Synthesis netlist & reports/            # area, timing, power, clocks
│   ├── Synthesis log file/
│   ├── post-synthesis formality script, reports & log/
│   ├── DFT script/                             # dft_script.tcl
│   ├── DFT Netlist and reports/
│   ├── DFT_log/
│   └── post-DFT Formality script, reports & log/
├── pnr/                                  # Encounter database, CTS spec, check reports, log
├── gls/                                  # Gate-level simulation (SDF, testbench, run.do)
└── SYS_TOP_Project_Report.pdf            # Full project report
```

---

## Results Summary

| Stage | Result |
|---|---|
| Synthesis: total cell area | **19,567 µm²** (1,963 cells, 343 sequential) |
| DFT: total cell area | **21,965 µm²** (1,982 cells, 343 sequential, +12% for scan) |
| Setup timing (synthesis) | Slack **MET** |
| Hold timing (synthesis) | Slack **MET** |
| Formality, post-synthesis | **Verification SUCCEEDED** |
| Formality, post-DFT | **Verification SUCCEEDED** |
| Antenna check (P&R) | **No violations found** |
| Connectivity check (P&R) | **No problems or warnings** |
| Geometry/DRC check (P&R) | **No DRC violations** |

Full reports (timing, power, clocks and Formality points) are in the corresponding folders.

---

## How to Run

> Commercial EDA tools and the TSMC library are required. Library paths are not included in this repo, so update them in the scripts first.

**1. RTL simulation**
```bash
cd rtl/RTL_list_tb_run_wave
vsim -do run.do          # compiles sourcefile.list, runs tb_sys_top, loads waves
```

**2. Synthesis (Design Compiler)**
```bash
dc_shell -f "backend/Synthesis scripts & constraints file/syn_script.tcl" | tee syn.log
```

**3. Post-synthesis equivalence (Formality)**
```bash
fm_shell -f "backend/post-synthesis formality script/syn_fm_script.tcl" | tee syn_fm.log
```

**4. DFT scan insertion**
```bash
dc_shell -f "backend/DFT script/dft_script.tcl" | tee dft.log
```

**5. Post-DFT equivalence (Formality)**
```bash
fm_shell -f "backend/post-DFT Formality script/dft_fm_script.tcl" | tee dft_fm.log
```

**6. Place and route (Encounter)**: restore the saved design:
```tcl
restoreDesign pnr/SYS_TOP_chip_f.enc
```

**7. Gate-level simulation**
```bash
cd gls
vsim -do run.do          # SYS_TOP.v netlist + SYS_TOP.sdf + tb_sys_top.v
```

---

## Tools Used

| Purpose | Tool |
|---|---|
| Simulation | ModelSim / QuestaSim |
| Lint, CDC, RDC | Synopsys SpyGlass |
| Synthesis and DFT | Synopsys Design Compiler |
| Equivalence checking | Synopsys Formality |
| Place and route | Cadence Encounter (First Encounter 08.10) |
| Technology | TSMC CL013G standard cells |

---

## Notes

- Large generated artifacts (waveform dumps such as `.vcd`/`.wlf`, simulator `work/` libraries, and Formality `FM_WORK/`) are excluded from version control via `.gitignore`.
- The testbenches cover command decoding, register read/write, ALU operations, and UART error cases.

---

## Author

## George Jan George

---

## License

Add a license of your choice (e.g. MIT) in a `LICENSE` file. Note that the TSMC library files and EDA tool outputs may carry their own restrictions.
