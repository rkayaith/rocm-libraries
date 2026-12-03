#!/bin/bash
# sweep1 (inside the container): diagnostics (wrong results, labels dg*) and first variants on the linear-map port (lin)
set -e
cd /workspace; K=base/c128-x.s; O=kernels/s1; mkdir -p $O
G='python3 patches/spec1792.py'
F='--plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 3 --m 1792'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
$G $K $O/lin.s $F --seq "$Q"
$G $K $O/dg-noepi.s $F --seq "$Q" --dx noepi
$G $K $O/dg-store.s $F --seq "$Q" --fdx storeonly
$G $K $O/dg-nowait.s $F --seq "$Q" --fdx nowait
$G $K $O/dg-noreset.s $F --seq "$Q" --noreset
$G $K $O/dg-noa.s $F --seq "$Q" --dx noa
$G $K $O/dg-nob.s $F --seq "$Q" --dx nob
$G $K $O/a3.s $F --seq 'A0,A1,A2|P,B0,B1,B2,B3,A3'
$G $K $O/ps1.s --plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 1 --m 1792 --seq "$Q"
$G $K $O/ps6.s --plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 6 --m 1792 --seq "$Q"
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; done
(cd $O && sha256sum *.s > SHA256SUMS)
