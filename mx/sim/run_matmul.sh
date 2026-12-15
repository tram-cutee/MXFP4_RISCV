#!/bin/bash
# Nhan ma tran MXFP4: sinh du lieu tu golden model, bien dich mx/sw/mx_matmul.c, chay tren CPU (iverilog, tb_mx_cpu), kiem tra.
# Dung: W=/tmp/mx_mm ./mx/sim/run_matmul.sh
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
REPO=$HERE/../..
W=${W:-/tmp/mx_mm}; mkdir -p "$W/out"
PYTHONPATH=$REPO/mx/golden:$REPO/mx/sw python3 $REPO/mx/sw/gen_matmul_data.py "$W"
EXTRA="-I$REPO/mx/sw -I$W -Wall -Wextra" OUT="$W/out" bash $REPO/sim/build.sh $REPO/mx/sw/mx_matmul.c
VVP_ARGS="+expect_illegal=0" $HERE/run_iverilog.sh "$W/out" $REPO/mx/tb/tb_mx_cpu.sv ${MAX_CYCLES:-3000000} 2>&1 | grep -v "sorry:\|WARNING" | tee "$W/sim.log"
grep -q '^PASS' "$W/sim.log" || { echo "matmul: FAIL"; exit 1; }
echo "matmul: PASS (MX va C thuan deu khop bit golden)"
