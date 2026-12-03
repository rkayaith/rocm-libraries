#!/bin/bash
# sweep5 (inside the container): HBM vs per-CU diagnostics (wrong results)
set -e
cd /workspace; K=base/c128-x.s; O=kernels/s5; mkdir -p $O
G='python3 patches/spec1792.py'
F='--plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 3 --m 1792'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
$G $K $O/lin.s $F --seq "$Q"
$G $K $O/dg-samew.s $F --seq "$Q" --dx samew
$G $K $O/dg-noepi.s $F --seq "$Q" --dx noepi
$G $K $O/dg-noa.s $F --seq "$Q" --dx noa
$G $K $O/dg-samewx.s $F --seq "$Q" --dx samewx
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; done
(cd $O && sha256sum *.s > SHA256SUMS)
