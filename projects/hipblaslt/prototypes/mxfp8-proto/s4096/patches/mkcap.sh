#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# usage: mkcap.sh NAME GENDIR SUBSTRINGS [ENV=VAL ...]  -> lib/NAME (develop install + that generated kernel as the only
# MX-F8 Bias_SAB solution, Equality on (4096,32,1,1280)), results/cap/NAME (capture on HIP0 = physical GPU3, no timing).
set -e; n=$1 g=$2 sub=$3; shift 3; cd /workspace
D=$(ls tl/$g/1_BenchmarkProblems/*/00_Final/caches/*/source/library/gfx950/TensileLibrary.dat.zlib)
rm -rf lib/$n; mkdir -p lib; IMPORT_BASE=${IMPORT_BASE:-/workspace/cibase} python3 patches/import_lib.py /workspace/lib/$n "32:0:$D:$sub" | tail -2
rm -rf results/cap/$n
timeout 600 bash asmlab/scripts/capture.sh /workspace/results/cap/$n hipbmm ASMLAB_LIB=/workspace/lib/$n "$@" > results/capture-$n.log 2>&1 || echo capfail
tail -2 results/capture-$n.log; grep -c armed=1 results/cap/$n/launches.log; sed -n '/armed=1/{n;p}' results/cap/$n/launches.log | grep -o 'MT[0-9x]*\|PGR[0-9]\|NTA[0-9]\|grid=[0-9,]*' | tr '\n' ' '; echo
