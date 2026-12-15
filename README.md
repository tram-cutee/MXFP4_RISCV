# RV32I 5-stage pipeline (Harris & Harris style)

SystemVerilog core: 5-stage pipeline (IF/ID/EX/MEM/WB), hazard unit with forwarding, stall (load-use) and flush (branch/jump resolved in EX). No UART/peripherals.

## Status (honest)
- ISA self-test (`sim/test_isa.c`): 27/27 pass in xsim (my simulation).
- CoreMark (simulation, 10 iterations, -O2, rv32i, software mul/div): CRCs match the reference values; **0.925 CoreMark/MHz** (~46 CoreMark at 50 MHz). Simulation result, not an official score (run is < 10 s).
- CPI ≈ 1.44 (estimated from stall/flush counters, not measured retirement).
- Vivado (xc7a100t, 20 ns, core only, no memory): 1,529 LUT, 1,595 FF, 0 BRAM, 0 DSP, WNS +2.459 ns; power ≈ 0.10 W (vectorless estimate).
- Not covered: FENCE/ECALL/EBREAK, CSR, interrupts.

## Layout
- `riscv_32i.sv` (top of core), `Control_Unit.sv`, `Datapath.sv`, `Hazard_Unit.sv`, `ALU.sv`, `regfile.sv`
- `top.sv`, `imem.sv`, `dmem.sv`: simple memories (imem 0x0, dmem 0x10000, cycle counter 0x10000008)
- `sim/`: toolchain scripts, `test_isa.c`, CoreMark port, `tb_coremark.sv`

## Run (Vivado xsim + riscv gcc)
```
cd sim
./build.sh test_isa.c && ./run_sim.sh
./build_coremark.sh 10 && ./run_sim.sh
```
CoreMark itself is not included; `build_coremark.sh` expects a clone of eembc/coremark (Apache-2.0).

## MXFP4 extension
Xem `MXFP4_ISA.md` (đặc tả, kết quả kiểm chứng) và `SPEC_STATUS.md` (đối chiếu với `spec.md`). Nhân ma trận MXFP4: `mx/sim/run_matmul.sh`.
