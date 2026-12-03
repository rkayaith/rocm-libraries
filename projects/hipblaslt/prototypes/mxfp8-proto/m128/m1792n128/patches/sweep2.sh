#!/bin/bash
# sweep2 (inside the container): load-path diagnostics (wrong results, dg*) and cache bits of the A/B loads on lin
set -e
cd /workspace; K=base/c128-x.s; O=kernels/s2; mkdir -p $O
G='python3 patches/spec1792.py'
F='--plain --ring 4 --ahead 3 --spre --rfirst --dred --dwide --fpoll --enc add1 --obits= --edoff --pipe --psleep 3 --m 1792'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
$G $K $O/lin.s $F --seq "$Q"
$G $K $O/dg-areg.s $F --seq "$Q" --dx areg
$G $K $O/dg-breg.s $F --seq "$Q" --dx breg
$G $K $O/apl.s $F --seq "$Q" --abits=
$G $K $O/asc0.s $F --seq "$Q" --abits='sc0 nt'
$G $K $O/asc1.s $F --seq "$Q" --abits='sc1 nt'
$G $K $O/bnt.s $F --seq "$Q" --bbits=nt
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; done
(cd $O && sha256sum *.s > SHA256SUMS)
python3 patches/spec1792.py base/c128-x.s /tmp/r.s --plain --ring 4 --ahead 3 --spre --rfirst --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --dred --dwide --fpoll --enc add1 --pairmap --splits 5 --obits= --edoff --pipe --psleep 3 > /dev/null
echo "regression m128c pq: $(sha256sum /tmp/r.s | cut -c1-16) (expect 3847caee700e58f2)"
