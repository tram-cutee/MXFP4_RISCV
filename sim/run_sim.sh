#!/bin/bash
# Dung: ./run_sim.sh   (chay mo phong xsim voi imem.hex/dmem.hex trong thu muc out/)
set -e
source /tools/Xilinx/Vivado/2024.1/settings64.sh >/dev/null 2>&1 || true
HERE=$(cd "$(dirname "$0")" && pwd)
RTL=$HERE/..
OUT=${OUT:-$HERE/out}
cd "$OUT"
xvlog -sv $RTL/ALU.sv $RTL/Control_Unit.sv $RTL/Datapath.sv $RTL/Hazard_Unit.sv $RTL/regfile.sv $RTL/riscv_32i.sv $RTL/imem.sv $RTL/dmem.sv $RTL/top.sv $HERE/tb_coremark.sv > xvlog.log 2>&1 || { cat xvlog.log; exit 1; }
xelab -debug off -O2 --timescale 1ns/1ps -generic_top MAX_CYCLES=${MAX_CYCLES:-500000000} tb_coremark -s tbsim > xelab.log 2>&1 || { tail -30 xelab.log; exit 1; }
xsim tbsim -runall -nolog $XSIM_ARGS 2>&1 | grep -v "^\*\*\*\|^Time resolution\|^source\|^INFO\|^#\|^run\|^$" 
