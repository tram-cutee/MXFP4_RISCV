#!/bin/bash
# Phase 5: sinh du lieu tu golden model, bien dich kernel mau (mx/sw/mx_kernels.c), chay tren CPU (iverilog, tb_mx_cpu), kiem tra.
# Dung: W=/tmp/mx_p5 ./mx/sim/run_p5.sh
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
REPO=$HERE/../..
W=${W:-/tmp/mx_p5}; mkdir -p "$W/out"
PYTHONPATH=$REPO/mx/golden python3 $REPO/mx/sw/gen_p5_data.py "$W"
EXTRA="-I$REPO/mx/sw -I$W -Wall -Wextra" OUT="$W/out" bash $REPO/sim/build.sh $REPO/mx/sw/mx_kernels.c
VVP_ARGS="+expect_illegal=0" $HERE/run_iverilog.sh "$W/out" $REPO/mx/tb/tb_mx_cpu.sv ${MAX_CYCLES:-3000000} 2>&1 | grep -v "sorry:\|WARNING" | tee "$W/sim.log"
python3 -I $REPO/mx/sw/check_p5.py "$W/sim.log" "$W/mx_data.json"
