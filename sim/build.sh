#!/bin/bash
# Dung: ./build.sh <ten_chuong_trinh> <file.c ...>   (tao imem.hex, dmem.hex trong thu muc hien tai)
set -e
export PATH=$PATH:/tools/Xilinx/Vitis/2024.1/gnu/riscv/lin/riscv64-unknown-elf/bin
CC=riscv64-unknown-elf-gcc
HERE=$(cd "$(dirname "$0")" && pwd)
OUT=${OUT:-$HERE/out}; mkdir -p "$OUT"
FLAGS="-march=rv32i -mabi=ilp32 -O2 -ffreestanding -fno-pic -mno-relax -fno-asynchronous-unwind-tables -nostdlib -nostartfiles -Wl,--build-id=none"
$CC $FLAGS $EXTRA -T "$HERE/link.ld" -o "$OUT/prog.elf" "$HERE/crt0.S" "$HERE/sim_lib.c" "$@" -lgcc
riscv64-unknown-elf-size "$OUT/prog.elf"
python3 -I "$HERE/hex.py" "$OUT/prog.elf" "$OUT"
riscv64-unknown-elf-objdump -d "$OUT/prog.elf" > "$OUT/prog.dump"
