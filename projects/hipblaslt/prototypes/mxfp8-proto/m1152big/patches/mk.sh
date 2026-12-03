#!/bin/bash
# mk.sh NAME EMITTER [KEY=VAL ...] (inside the container): emit kernels/NAME.s from ext/big8k-tmpl.s, apply hazscan fix
# (gfx950 software hazards, llc rules) and verify the scan is clean; prints the emitter line and the scan summary.
cd /workspace; n=$1; em=$2; shift 2; mkdir -p kernels results/build
python3 patches/$em ext/big8k-tmpl.s kernels/$n.raw.s "$@" || exit 1
python3 patches/hazscan.py fix kernels/$n.raw.s kernels/$n.s > results/build/$n.fix.txt 2>&1 || { tail -3 results/build/$n.fix.txt; exit 1; }
python3 patches/hazscan.py scan kernels/$n.s > results/build/$n.scan.txt 2>&1
echo "$n: $(tail -1 results/build/$n.fix.txt | cut -c1-200) | scan: $(tail -1 results/build/$n.scan.txt | cut -c1-200)"
rm -f kernels/$n.raw.s
