#!/bin/bash
# mx.fadd: sinh vector + test, chay unit test (tb_mx_fadd) va test qua CPU (p7_fadd, p7_fadd_illegal) bang iverilog.
# Can: iverilog, riscv64-unknown-elf-gcc, python3, numpy.   Dung: run_p7.sh
set -e
HERE=$(cd "$(dirname "$0")" && pwd); REPO=$HERE/../..
W=${W:-/tmp/mx_p7}; mkdir -p $W/func $W/ill
export PATH=$PATH:/tools/Xilinx/Vitis/2024.1/gnu/riscv/lin/riscv64-unknown-elf/bin
TB=$REPO/mx/tb/tb_mx_cpu.sv
python3 $REPO/mx/golden/gen_fadd_vectors.py $REPO/mx/vectors
python3 -I $REPO/mx/tests/gen_p7_tests.py
echo "== tb_mx_fadd (khoi, bit-exact voi golden)"
( cd $REPO/mx/tb && iverilog -g2012 -o $W/tb_fadd.vvp ../rtl/mxfp4_unit.sv tb_mx_fadd.sv && vvp -n $W/tb_fadd.vvp | grep -E "^Luot|PASS|FAIL|SAI|TIMEOUT" )
( cd $REPO/sim && OUT=$W/func bash build.sh ../mx/tests/p7_fadd.S >/dev/null && OUT=$W/ill bash build.sh ../mx/tests/p7_fadd_illegal.S >/dev/null )
N=$(cat $REPO/mx/tests/p7_fadd_illegal.count)
echo "== p7_fadd (qua CPU)";    VVP_ARGS="+expect_illegal=0" $HERE/run_iverilog.sh $W/func $TB 3000000 2>&1 | grep -E "^\[SIM\]|PASS|FAIL|LOI|TIMEOUT"
echo "== p7_fadd_illegal";      VVP_ARGS="+expect_illegal=1 +illegal_count=$N" $HERE/run_iverilog.sh $W/ill $TB 200000 2>&1 | grep -E "^\[SIM\]|PASS|FAIL|LOI|TIMEOUT"
