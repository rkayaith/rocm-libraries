#!/bin/bash
# bdg.sh VARIANT_OPTS... (in the container): attribution diagnostics (wrong output) of the decode kernel with the given
# options for every (M, N): E empty, W weights (+ compact panel) only, M all loads no LDS reads / MFMAs, L no activation
# loads, A one weight step only -> kernels/dg/m{M}_n{N}_{E,W,M,L,A}.s (hazfix'ed; diagnostics not hazscan-gated)
set -e; cd /workspace; o=kernels/dg; mkdir -p $o
declare -A C=(
  [1152]="K=5120 R=5 S=2 rows=c RC=4 nt=1 xcd=1 xpos=2"
  [1792]="K=5120 R=7 S=2 rows=c RC=7 nt=1 xcd=1 xpos=2"
  [4096]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1"
  [5120]="K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=2"
  [8192]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1")
for m in ${MS:-1152 1792 4096 5120 8192}; do for n in ${NS:-1 4}; do
  for d in E:empty W:nolds+nods+nomfma M:nomfma+nods L:nolds A:noa; do
    python3 patches/gen3.py $o/m${m}_n${n}_${d%%:*}.s NT=$n ${C[$m]} "$@" diag=${d#*:} > /dev/null; python3 patches/hazfix.py $o/m${m}_n${n}_${d%%:*}.s > /dev/null
  done
done; done
(cd $o && sha256sum *.s > SHA256SUMS); ls $o | wc -l
