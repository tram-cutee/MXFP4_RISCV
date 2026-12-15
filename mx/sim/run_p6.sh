#!/bin/bash
# Phase 6 (kien truc B): sinh test, build, chay p6_hazard va p6_rand_<seed> tren tb_mx_cpu (co bat bien moi), roi hoi quy p3/p4.
# Can: iverilog, riscv64-unknown-elf-gcc, python3.   Dung: run_p6.sh [bo_qua_hoi_quy]
set -e
HERE=$(cd "$(dirname "$0")" && pwd); REPO=$HERE/../..
W=${W:-/tmp/mx_p6}; mkdir -p $W
export PATH=$PATH:/tools/Xilinx/Vitis/2024.1/gnu/riscv/lin/riscv64-unknown-elf/bin
TB=$REPO/mx/tb/tb_mx_cpu.sv
rm -f $REPO/mx/tests/p6_*.S $REPO/mx/tests/p6_*.map
python3 -I $REPO/mx/tests/gen_p6_tests.py > $W/gen.log
run() { # ten
  mkdir -p $W/$1
  ( cd $REPO/sim && OUT=$W/$1 bash build.sh ../mx/tests/$1.S >/dev/null )
  echo "== $1"; VVP_ARGS="+expect_illegal=0" $HERE/run_iverilog.sh $W/$1 $TB 3000000 2>&1 | grep -E "^\[SIM\] ma thoat|PASS|FAIL|LOI|TIMEOUT"
}
for f in $REPO/mx/tests/p6_*.S; do run $(basename $f .S); done
if [ -z "$1" ]; then W=${W}_p4 $HERE/run_p4.sh 2>&1 | grep -E "^==|PASS|FAIL|LOI|\[SIM\]"; fi
