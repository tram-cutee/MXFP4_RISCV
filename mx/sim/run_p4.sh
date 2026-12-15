#!/bin/bash
# Chay lai kiem tra Phase 4 bang iverilog (p4_func, p4_illegal), roi hoi quy Phase 3 (run_p3.sh). Can: iverilog, riscv64-unknown-elf-gcc, python3.
set -e
HERE=$(cd "$(dirname "$0")" && pwd); REPO=$HERE/../..
W=${W:-/tmp/mx_p4}; mkdir -p $W/func $W/ill
export PATH=$PATH:/tools/Xilinx/Vitis/2024.1/gnu/riscv/lin/riscv64-unknown-elf/bin
TB=$REPO/mx/tb/tb_mx_cpu.sv
python3 -I $REPO/mx/tests/gen_p4_tests.py
( cd $REPO/sim && OUT=$W/func bash build.sh ../mx/tests/p4_func.S >/dev/null && OUT=$W/ill bash build.sh ../mx/tests/p4_illegal.S >/dev/null )
N=$(cat $REPO/mx/tests/p4_illegal.count)
echo "== p4_func";    VVP_ARGS="+expect_illegal=0" $HERE/run_iverilog.sh $W/func $TB 200000 2>&1 | grep -E "^\[SIM\]|PASS|FAIL|LOI|TIMEOUT"
echo "== p4_illegal"; VVP_ARGS="+expect_illegal=1 +illegal_count=$N" $HERE/run_iverilog.sh $W/ill $TB 200000 2>&1 | grep -E "^\[SIM\]|PASS|FAIL|LOI|TIMEOUT"
echo "== hoi quy Phase 3 + test_isa"; W=${W}_p3 $HERE/run_p3.sh 2>&1 | grep -E "^==|PASS|FAIL|LOI|\[SIM\]"
