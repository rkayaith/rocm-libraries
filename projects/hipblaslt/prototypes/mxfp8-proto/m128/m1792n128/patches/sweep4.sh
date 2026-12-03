#!/bin/bash
# sweep4 (inside the container): partial-store / reload cache bits, A-only-before-wait orders
set -e
cd /workspace; K=base/c128-x.s; O=kernels/s4; mkdir -p $O
G='python3 patches/spec1792.py'
F='--plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 3 --m 1792'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
$G $K $O/lin.s $F --seq "$Q"
$G $K $O/pnt.s $F --seq "$Q" --pbits=nt
$G $K $O/pwt.s $F --seq "$Q" --pbits=sc1
$G $K $O/pwt-r0.s $F --seq "$Q" --pbits=sc1 --rbits=sc0
$G $K $O/pwt-r1.s $F --seq "$Q" --pbits=sc1 --rbits=sc1
$G $K $O/psys.s $F --seq "$Q" --pbits='sc0 sc1'
$G $K $O/r0.s $F --seq "$Q" --rbits=sc0
$G $K $O/qa0.s $F --seq 'A0|P,B0,B1,B2,B3,A1,A2,A3'
$G $K $O/qa0b.s $F --seq 'A0|P,B0,A1,B1,B2,B3,A2,A3'
$G $K $O/qpb.s $F --seq 'A0,A1|B0,B1,B2,B3,P,A2,A3'
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; done
(cd $O && sha256sum *.s > SHA256SUMS)
