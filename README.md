# Single-Core RV32I RISC-V Processor (Verilog)

A modular 32-bit single-cycle **RV32I** RISC-V processor designed and verified in Verilog HDL, including unit/system testbenches and a standalone FPGA-synthesizable RTL hierarchy implemented for the **Digilent Arty A7-100T (`xc7a100tcsg324-1`)**.

## Architecture Overview

* **ISA:** 32-bit RISC-V (`RV32I` base integer subset: `ADD`, `SUB`, `AND`, `OR`, `SLT`, load/store, and branch operations)
* **Simulation RTL (`rtl/`):** Modular single-cycle datapath and control hierarchy integrated under `RISCV_Top`
* **Synthesizable RTL (`synth/`):** Standalone FPGA-ready Verilog source set tailored for AMD Vivado synthesis without simulation-only constructs
* **Verification (`tb/`):** Individual unit testbenches for core submodules plus full-processor system simulation (`RISCV_tb.v`)

## Repository Structure

```text
.
├── rtl/
│   ├── core/          # Core datapath, control, and memory modules
│   └── top/           # Top-level single-core integration (RISCV_Top.v)
├── synth/             # Standalone FPGA-synthesizable RV32I RTL set
├── tb/
│   ├── unit/          # Unit-level submodule testbenches
│   └── system/        # Full-system processor testbench (RISCV_tb.v)
├── .gitignore
└── README.md
```

## Module Summary

| Path | File(s) | Responsibility |
|---|---|---|
| `rtl/core/` | `Program_Counter.v`, `Instruction_Memory.v` | Instruction fetch address sequencing and instruction storage |
| `rtl/core/` | `Control_Unit.v`, `ALU_Control.v`, `ALU_Source_MUX.v` | Opcode/funct decoding, ALU operation selection, and operand multiplexing |
| `rtl/core/` | `Reg_File.v`, `Extend.v`, `ALU.v`, `Data_Mem.v` | 32-bit register file, immediate generation, arithmetic/logic execution, and data memory |
| `rtl/top/` | `RISCV_Top.v` | Top-level RV32I processor integration |
| `synth/` | `RISCV_Top.v` + core submodules | Standalone synthesizable RTL hierarchy for FPGA synthesis |

## FPGA Implementation Results (Arty A7-100T)

Post-route out-of-context (`-mode out_of_context`) implementation results targeting **Xilinx Artix-7 `xc7a100tcsg324-1`** in AMD Vivado at a **50 MHz** (`20.000 ns`) clock constraint.

### Resource Utilization

| Resource | Used | Available | Utilization (%) |
|---|---:|---:|---:|
| Slice LUTs | 261 | 63,400 | 0.41% |
| &nbsp;&nbsp;↳ LUT as Memory (LUTRAM) | 76 | 19,000 | 0.40% |
| Slice Registers (FFs) | 30 | 126,800 | 0.02% |
| Block RAM Tiles | 0 | 135 | 0.00% |
| DSP48E1 Slices | 0 | 240 | 0.00% |

*Implementation note: Vivado infers the register file and data memory as distributed RAM (`76` LUTRAMs) and optimizes the word-aligned `PC[1:0]` bits, leaving `30` flip-flops for `PC[31:2]`.*

### Timing & Power Summary

| Metric | Result |
|---|---|
| Target Clock Frequency | 50.0 MHz (`20.000 ns` period) |
| Worst Negative Slack (WNS) | `+4.998 ns` (`0` failing endpoints / `794` total) |
| Worst Hold Slack (WHS) | `+0.204 ns` (`0` failing endpoints / `794` total) |
| Worst Pulse Width Slack (WPWS) | `+8.750 ns` (`0` failing endpoints / `150` total) |
| Total On-Chip Power | `0.085 W` (`0.001 W` dynamic, `0.084 W` static) |

## Simulation

### Using Icarus Verilog (`iverilog`)

**Full-System Simulation**
```bash
iverilog -o riscv_sim.vvp rtl/core/*.v rtl/top/RISCV_Top.v tb/system/RISCV_tb.v
vvp riscv_sim.vvp
```

**Unit Testbench Example (ALU)**
```bash
iverilog -o alu_sim.vvp rtl/core/ALU.v tb/unit/ALU_TB.v
vvp alu_sim.vvp
```

### Using AMD Vivado

**GUI Flow**
1. Create an RTL project targeting `xc7a100tcsg324-1` and add `rtl/core/*.v` and `rtl/top/RISCV_Top.v` as **Design Sources** (or add `synth/*.v` for synthesis/implementation).
2. Add `tb/system/RISCV_tb.v` (or any file from `tb/unit/`) as **Simulation Sources**.
3. Set the target testbench as top and run **Behavioral Simulation**.

**CLI Flow (`xsim`)**
```bash
xvlog rtl/core/*.v rtl/top/RISCV_Top.v tb/system/RISCV_tb.v
xelab RISCV_tb -s riscv_sim
xsim riscv_sim -runall
```

## Verification Coverage

* **Unit Testbenches (`tb/unit/`):** `ALU_TB.v`, `TB_ALU_Control.v`, `TB_ALU_Source_MUX.v`, `TB_Control_Unit.v`, `TB_DataMem.v`, `TB_Extend.v`, `TB_RegFile.v`
* **System Testbench (`tb/system/`):** `RISCV_tb.v`

## Contributors

| GitHub | Module Ownership |
|---|---|
| `akhileeyyy` | Program Counter, Instruction Memory, `RISCV_Top` integration, system testbench, standalone `synth/` RTL, and documentation |
| `08ajithg-cmyk` | RV32I ALU, ALU Control, ALU Source MUX, and corresponding unit testbenches |
| `amithegde0404` | Register File, Immediate Extend, and corresponding unit testbenches |
| `charanjeeth449-svg` | Control Unit, Data Memory, and corresponding unit testbenches |
