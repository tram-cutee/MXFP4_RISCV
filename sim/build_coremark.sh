#!/bin/bash
# Dung: ./build_coremark.sh [so_vong_lap]   (mac dinh 1)  -> tao out/imem.hex, out/dmem.hex
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
CM=$HERE/../../bench/coremark
ITER=${1:-1}
EXTRA="-I$CM -I$HERE/cm_port -DITERATIONS=$ITER -DPERFORMANCE_RUN=1 -DHAS_FLOAT=0 -DMAIN_HAS_NOARGC=1 -DFLAGS_STR=\"-O2_rv32i\"" \
  "$HERE/build.sh" $CM/core_list_join.c $CM/core_main.c $CM/core_matrix.c $CM/core_state.c $CM/core_util.c $HERE/cm_port/core_portme.c $HERE/cm_port/ee_printf.c
