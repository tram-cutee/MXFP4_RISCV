#!/bin/bash
# CHUA CHAY THU (workspace khong co QuestaSim/ModelSim). Lenh tuong duong run_p3.sh cho Questa.
# Dung: run_sim_questa.sh <out_dir co imem.hex, dmem.hex> [tb_top]     (mac dinh tb_mx_cpu)
# Chuong trinh imem.hex/dmem.hex tao bang sim/build.sh (xem run_p3.sh). imem.sv/dmem.sv doc hex tu thu muc chay.
set -e
HERE=$(cd "$(dirname "$0")" && pwd); REPO=$HERE/../..
OUT=$1; TBTOP=${2:-tb_mx_cpu}
cd "$OUT"
vlib work
vlog -sv $REPO/ALU.sv $REPO/Control_Unit.sv $REPO/Datapath.sv $REPO/Hazard_Unit.sv $REPO/regfile.sv $REPO/riscv_32i.sv \
     $REPO/imem.sv $REPO/dmem.sv $REPO/top.sv $REPO/mx/rtl/mxfp4_unit.sv $REPO/mx/rtl/scale_regfile.sv \
     $REPO/mx/tb/$TBTOP.sv $( [ "$TBTOP" = tb_coremark ] && echo $REPO/sim/tb_coremark.sv )
vsim -c $TBTOP -do "run -all; quit" ${VSIM_ARGS}     # vi du VSIM_ARGS="+expect_illegal=1 +illegal_count=50"
