#!/bin/bash
# sweep3 (inside the container): issue order, cache bits, write-back diagnostics on lin
set -e
cd /workspace; K=base/c128-x.s; O=kernels/s3; mkdir -p $O
G='python3 patches/spec1792.py'
F='--plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 3 --m 1792'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
$G $K $O/lin.s $F --seq "$Q"
$G $K $O/qi.s $F --seq 'A0,A1|P,B0,B1,A2,B2,A3,B3'
$G $K $O/qa1.s $F --seq 'A0|P,B0,A1,B1,A2,B2,A3,B3'
$G $K $O/qbp.s $F --seq 'A0,A1|B0,P,B1,B2,B3,A2,A3'
$G $K $O/qb2.s $F --seq 'A0,A1|P,B0,B1,B2,A2,B3,A3'
$G $K $O/a3nt.s $F --seq "$Q" --abits='sc0 sc1 nt'
$G $K $O/bsc0.s $F --seq "$Q" --bbits=sc0
$G $K $O/bsc1.s $F --seq "$Q" --bbits=sc1
$G $K $O/znt.s $F --seq "$Q" --zbits=nt
$G $K $O/dg-store.s $F --seq "$Q" --fdx storeonly
$G $K $O/dg-storewt.s $F --seq "$Q" --fdx storeonly --pbits=sc1
$G $K $O/dg-storent.s $F --seq "$Q" --fdx storeonly --pbits=nt
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; done
(cd $O && sha256sum *.s > SHA256SUMS)
