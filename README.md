# AMBA AHB5 Verification Project

SystemVerilog/UVM verification project for an AMBA AHB5-based bus system: an **AHB Manager** (master), an **AHB Slave**, and an **AHB Interconnect** (address decoder + response mux) connecting the manager to two slave memory regions, with three self-checking UVM environments that compare the RTL against golden reference models.

The protocol follows the AMBA AHB5 specification included in [`docs/AMBA_AHB5_spec.pdf`](docs/AMBA_AHB5_spec.pdf): single-address-phase transfers, `HTRANS` IDLE/BUSY/NONSEQ/SEQ flow with `HREADY`/`HRESP` handshaking, incrementing bursts, byte-strobe writes (`HWSTRB`), and the two-cycle `HRESP` ERROR response.

## What is in the design

| Module | Location | Role |
|---|---|---|
| `AHB_Manager` | `rtl/AHB_Manager.sv` | AHB master. An FSM (IDLE/BUSY/NONSEQ/SEQ) converts a simple request/response core interface (`core_req_opcode/addr/wdata/strb/burst/size`, with opcodes corresponding to 32-bit and 64-bit load/store operations) into AHB5 transfers: `HADDR`, `HTRANS`, `HWRITE`, `HSIZE`, `HBURST`, `HWDATA`, `HWSTRB`. Handles `HREADY` wait states and `HRESP` error (flushes the burst). |
| `AHB_Slave` | `rtl/AHB_Slave.sv` | AHB slave. Accepts selected transfers, flags a two-cycle ERROR response for unsupported transfer sizes (`8 << HSIZE` wider than the data bus), forwards write data/strobes downstream, and returns read data from the attached memory. |
| `AHB_Interconnect` | `rtl/AHB_Interconnect.sv` | Combinational address decode of `HADDR` into `HSEL0`/`HSEL1`, plus response multiplexing (`HRDATA`, `HREADY`, `HRESP`) from the previously selected slave. Slave 0 map: `0x1000`–`0x13FF`; slave 1 map: `0x2000`–`0x23FF` (1 KB each). |
| `AHB_FULL_WRAPPER` | `rtl/AHB_FULL_WRAPPER.sv` | Full system assembly: manager + interconnect + two `AHB_Slave` instances, each backed by a `memory` model (`0x1000` and `0x2000` base). |
| `AHB_Slave_Interconnect_wrapper` | `rtl/AHB_Slave_Interconnect_wrapper.sv` | Interconnect-side assembly: interconnect + two slaves (stimulus drives the manager side of the bus directly). |
| `memory` | `rtl/memory.sv` | Byte-addressable 1 KB memory model with strobe-based writes and word reads. |

## Verification architecture

Each environment (`tb/full`, `tb/manager`, `tb/slave_interconnect`) is a standard UVM testbench: sequencer/sequence/driver driving the `AHB_interface` requests, a monitor sampling responses through an analysis port, a scoreboard, and a functional-coverage collector. A `*_golden_reference` model is instantiated in each testbench top next to the DUT and computes expected values on the same stimuli; the scoreboard compares DUT vs. reference fields cycle by cycle. The manager and slave-interconnect environments additionally bind SVA checker modules (`AHB_Manager_assertions`, `AHB_Slave_Interconnect_assertions`) to the DUT.

`tb/reference/` also holds `Decoder.sv`, `Mux.sv` and `AHB_slave_if.sv`: these modules are used only inside `AHB_Slave_Interconnect_wrapper_golden_reference` (the DUT's `AHB_Interconnect` integrates equivalent decode/mux logic internally), so they ship with the reference model.

```mermaid
flowchart LR
    subgraph TB ["UVM testbench (per environment)"]
        SEQ[sequence] --> DRV[driver]
        DRV -->|"core_req_*<br>(opcode/addr/data/strobe)"| MGR
        MON[monitor] --> AP[analysis port]
        AP --> SB[scoreboard]
        AP --> COV[functional coverage]
    end
    subgraph DUT ["Design under test"]
        MGR[AHB_Manager] -->|"HADDR HTRANS HWRITE<br>HSIZE HBURST HWDATA HWSTRB"| IC[AHB_Interconnect<br>decode + response mux]
        IC -->|"HSEL0"| S0[AHB_Slave 0] --> MEM0[memory @0x1000]
        IC -->|"HSEL1"| S1[AHB_Slave 1] --> MEM1[memory @0x2000]
    end
    MGR -.->|"AHB_interface<br>sampled signals"| MON
    REF[Golden reference model<br>tb/reference] -.->|"*_ref expected<br>signals"| SB
```

## Repository layout

```
├── rtl/                    # Synthesizable design (manager, slave, interconnect, wrappers, memory)
├── tb/
│   ├── common/             # Shared AHB_interface (carries DUT + golden-reference signals)
│   ├── reference/          # Golden reference models (+ Decoder/Mux/AHB_slave_if used only by the reference)
│   ├── full/               # UVM env for the full system (manager + interconnect + 2 slaves + memories)
│   ├── manager/            # UVM env for AHB_Manager (with SVA assertions)
│   └── slave_interconnect/ # UVM env for AHB_Slave_Interconnect wrapper (with SVA assertions)
├── sim/                    # ModelSim/Questa .do scripts and compile file lists (.list)
├── constraints/            # Basys3 FPGA constraints (Constraints_basys3.xdc)
├── docs/                   # AMBA AHB5 specification PDF
└── .gitignore
```

## Tools

- **Siemens ModelSim / Questa** — simulation, UVM, and coverage. The `.do` scripts in `sim/` compile with `vlog -f <list>`, run with UVM and coverage enabled, and save a `.ucdb` coverage database.
- **AMD Vivado** — the Basys3 `.xdc` in `constraints/` targets a Digilent Basys 3 board.
- **UVM** (IEEE 1800.2) — `uvm_pkg` / `uvm_macros.svh` from the simulator's built-in UVM library.

## How to simulate

Run each environment from the `sim/` directory (paths inside the `.list` files are relative to it). Each script builds `work/`, compiles the file list, loads the corresponding `*_top` module, logs waves listed in the script, and saves coverage on exit.

```tcl
# In ModelSim/Questa, from the sim/ directory:
cd sim
vsim -do AHB_Full.do                 # full system: manager + interconnect + slaves + memories
vsim -do AHB_Manager.do              # AHB_Manager against its golden reference
vsim -do AHB_Slave_Interconnect.do   # interconnect + 2 slaves against the golden reference wrapper
```

Generated outputs (`work/`, `transcript`, `*.wlf`, `*.ucdb`, `*.log`) are excluded by `.gitignore`.

## Results

Coverage databases (`*.ucdb`) and `transcript`/`*.log` files are produced by each run; they are local build artifacts and are not committed. No scorekeeping or pass-rate numbers are asserted here — run an environment and check the scoreboard report and coverage summary in the simulator transcript.
