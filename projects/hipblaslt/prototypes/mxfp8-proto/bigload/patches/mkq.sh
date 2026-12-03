#!/bin/bash
# mkq.sh NAME [KEY=VAL ...] (inside the container): emitq.py (m1152big emitter + bigload EPQ) from kernels/m1152-tmpl.s, hazscan fix + clean scan
cd /workspace; n=$1; shift; mkdir -p results/build
python3 patches/emitq.py kernels/m1152-tmpl.s kernels/$n.raw.s "$@" > /dev/null || exit 1
python3 patches/hazscan_m.py fix kernels/$n.raw.s kernels/$n.s > results/build/$n.fix.txt 2>&1 || { tail -3 results/build/$n.fix.txt; exit 1; }
echo "$n: $(python3 patches/hazscan.py scan kernels/$n.s | tail -1 | cut -c1-80)"; rm -f kernels/$n.raw.s
