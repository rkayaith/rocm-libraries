#!/bin/bash
# build.sh (inside the container, cwd /workspace): m1792n128 kernels from the round-7 c128-x.s via spec1792.py, then hazfix.py.
# Regression: --m 1152 with the m128c final options must reproduce m128c pq (before hazfix) byte for byte.
set -e
cd /workspace; K=base/c128-x.s; O=kernels/b; mkdir -p $O
G='python3 patches/spec1792.py'
B='--plain --ring 4 --ahead 3 --spre --rfirst --seq A0,A1|P,B0,B1,B2,B3,A2,A3'
X="$B --dred --dwide --fpoll --enc add1"
F="$X --obits= --edoff --pipe --psleep 3"   # m128c final tail (4 splits here)
$G $K $O/pq1152.s $X --pairmap --splits 5 --obits= --edoff --pipe --psleep 3 --m 1152
$G $K $O/lin.s  $F --m 1792                  # linear XCD map: 7 tiles per XCD, grid 224
$G $K $O/pm.s   $F --m 1792 --pairmap        # both token tiles of a weight block on one XCD, grid 256
for f in lin pm; do $G $K $O/$f-trap.s $F --m 1792 --trap $([[ $f == pm ]] && echo --pairmap); done
for f in $O/*.s; do python3 patches/hazfix.py $f; done
(cd $O && sha256sum *.s > SHA256SUMS)
