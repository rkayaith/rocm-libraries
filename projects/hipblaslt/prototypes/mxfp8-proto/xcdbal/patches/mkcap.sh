#!/bin/bash
# usage: mkcap.sh NAME KERNEL.s|DAT_TLDIR SUBSTR  -> lib-NAME (one exact-size solution for T=2048), results/cap/NAME
# Assembles KERNEL.s (if given), imports it with the solution record from tl/<gen>, captures hipb_mm on the dev GPU.
set -e; n=$1; s=$2; gen=$3; sub=$4; cd /workspace
D=$(ls tl/$gen/1_BenchmarkProblems/*/00_Final/caches/*/source/library/gfx950/TensileLibrary.dat.zlib 2>/dev/null | head -1)
[ -n "$D" ] || D=$(find tl/$gen -name 'TensileLibrary*.dat.zlib' -path '*Final*' | head -1)
/opt/rocm/llvm/bin/clang -x assembler -target amdgcn-amd-amdhsa -mcpu=gfx950 -mcode-object-version=4 -c $s -o ${s%.s}.o
python3 patches/import_lib.py /workspace/lib-$n 2048:0:$D:$sub:/workspace/${s%.s}.o | tail -1
rm -rf results/cap/$n
HIP_VISIBLE_DEVICES=${CAPDEV:-1} ASMLAB_T=2048 ASMLAB_LIB=/workspace/lib-$n timeout 900 bash asmlab/scripts/capture.sh /workspace/results/cap/$n hipbmm -- --data probe > results/logs/capture-$n.log 2>&1 || echo capfail
grep -o '"name": "[^"]*"\|"grid": \[[0-9, ]*\]' results/cap/$n/caps/*/meta.json | cut -c1-120
