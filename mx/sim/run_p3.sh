#!/bin/bash
# Chay lai toan bo kiem tra Phase 3 bang iverilog: sinh test, build, chay p3_func, p3_illegal, test_isa (27 test).
# CoreMark (chay lau): xem cuoi file.  Can: iverilog, riscv64-unknown-elf-gcc, python3.
set -e
HERE=$(cd "$(dirname "$0")" && pwd); REPO=$HERE/../..
W=${W:-/tmp/mx_p3}; mkdir -p $W/func $W/ill $W/isa
export PATH=$PATH:/tools/Xilinx/Vitis/2024.1/gnu/riscv/lin/riscv64-unknown-elf/bin
TB=$REPO/mx/tb/tb_mx_cpu.sv
python3 -I $REPO/mx/tests/gen_p3_tests.py
( cd $REPO/sim && OUT=$W/func bash build.sh ../mx/tests/p3_func.S >/dev/null && OUT=$W/ill bash build.sh ../mx/tests/p3_illegal.S >/dev/null && OUT=$W/isa bash build.sh test_isa.c >/dev/null )
N=$(cat $REPO/mx/tests/p3_illegal.count)
echo "== p3_func";    VVP_ARGS="+expect_illegal=0" $HERE/run_iverilog.sh $W/func $TB 2000000 2>&1 | grep -E "^\[SIM\]|PASS|FAIL|LOI|TIMEOUT"
echo "== p3_illegal"; VVP_ARGS="+expect_illegal=1 +illegal_count=$N" $HERE/run_iverilog.sh $W/ill $TB 200000 2>&1 | grep -E "^\[SIM\]|PASS|FAIL|LOI|TIMEOUT"
echo "== test_isa (tb_coremark cua ban)"; $HERE/run_iverilog.sh $W/isa 2>&1 | grep -E "PASS|FAIL|SIM"
# CoreMark 10 vong (khoang vai phut tren iverilog): 
#   mkdir -p $W/cm && (cd $REPO/sim && OUT=$W/cm bash build_coremark.sh 10) && $HERE/run_iverilog.sh $W/cm "" 30000000
