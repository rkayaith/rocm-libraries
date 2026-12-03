#!/bin/bash
# sweep6 (inside the container): L2-prefetch workgroups (grid 256) on lin
set -e
cd /workspace; K=base/c128-x.s; O=kernels/s6; mkdir -p $O
G='python3 patches/spec1792.py'
F='--plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 3 --m 1792'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
$G $K $O/lin.s $F --seq "$Q"
$G $K $O/pf.s $F --seq "$Q" --pf
$G $K $O/pfpl.s $F --seq "$Q" --pf --pfbits=
$G $K $O/pfb.s $F --seq "$Q" --pf --pfb
$G $K $O/pf43.s $F --seq "$Q" --pf --pft 4,3
$G $K $O/pf4321.s $F --seq "$Q" --pf --pft 4,3,2,1
$G $K $O/pf234.s $F --seq "$Q" --pf --pft 2,3,4
$G $K $O/pf-trap.s $F --seq "$Q" --pf --trap
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; done
(cd $O && sha256sum *.s > SHA256SUMS)
