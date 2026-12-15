#!/bin/bash
# Chay mot chuong trinh (imem.hex, dmem.hex trong <out_dir>) tren top bang iverilog, voi testbench tuy chon.
# Dung: run_iverilog.sh <out_dir> [tb.sv] [MAX_CYCLES]      mac dinh tb = sim/tb_coremark.sv (tb cua ban)
# Lenh Questa/ModelSim tuong duong (CHUA chay thu): xem run_sim_questa.sh
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
REPO=$HERE/../..
OUT=$(cd "$1" && pwd); TB=${2:-$REPO/sim/tb_coremark.sv}; MAXC=${3:-5000000}
TBTOP=$(basename "$TB" .sv)
cd "$OUT"
iverilog -g2012 -o tbsim.vvp -P $TBTOP.MAX_CYCLES=$MAXC \
  $REPO/ALU.sv $REPO/Control_Unit.sv $REPO/Datapath.sv $REPO/Hazard_Unit.sv $REPO/regfile.sv \
  $REPO/riscv_32i.sv $REPO/imem.sv $REPO/dmem.sv $REPO/top.sv \
  $REPO/mx/rtl/mxfp4_unit.sv $REPO/mx/rtl/scale_regfile.sv $TB ${EXTRA_SV}
vvp -n tbsim.vvp ${VVP_ARGS}
