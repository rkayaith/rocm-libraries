#!/bin/bash
# sweep7 (inside the container): slot touch before the polls
set -e
cd /workspace; K=base/c128-x.s; O=kernels/s7; mkdir -p $O
G='python3 patches/spec1792.py'
F='--plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 3 --m 1792'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
$G $K $O/lin.s $F --seq "$Q"
for t in 0 2 3 4 5; do $G $K $O/t$t.s $F --seq "$Q" --touch $t; done
$G $K $O/t4p.s $F --seq "$Q" --touch 4 --tbits=
$G $K $O/t4s.s $F --seq "$Q" --touch 4 --tbits='sc0 sc1'
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; done
(cd $O && sha256sum *.s > SHA256SUMS)
