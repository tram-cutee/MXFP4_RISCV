#!/bin/bash
# Chay mo phong bang Questa (da thu voi Questa Intel FPGA Starter 2021.2: p3_func, p3_illegal, test_isa deu PASS).
# Can: vlib/vlog/vsim trong PATH va license (LM_LICENSE_FILE). Questa chat hon xsim o dmem.sv (vopt-7061), nen suppress.
# Dung: run_sim_questa.sh <out_dir co imem.hex, dmem.hex> [tb_top]     (mac dinh tb_mx_cpu)
# Voi tb_coremark (o sim/) dung de chay test_isa/CoreMark. Chuong trinh imem.hex/dmem.hex tao bang sim/build.sh (xem run_p3.sh). imem.sv/dmem.sv doc hex tu thu muc chay.
set -e
HERE=$(cd "$(dirname "$0")" && pwd); REPO=$HERE/../..
OUT=$1; TBTOP=${2:-tb_mx_cpu}
cd "$OUT"
vlib work
vlog -sv $REPO/ALU.sv $REPO/Control_Unit.sv $REPO/Datapath.sv $REPO/Hazard_Unit.sv $REPO/regfile.sv $REPO/riscv_32i.sv \
     $REPO/imem.sv $REPO/dmem.sv $REPO/top.sv $REPO/mx/rtl/mxfp4_unit.sv $REPO/mx/rtl/scale_regfile.sv \
     $( [ "$TBTOP" = tb_coremark ] && echo $REPO/sim/tb_coremark.sv || echo $REPO/mx/tb/$TBTOP.sv )
vsim -c $TBTOP -suppress 7061 -do "run -all; quit" ${VSIM_ARGS}     # vi du VSIM_ARGS="+expect_illegal=1 +illegal_count=50"
