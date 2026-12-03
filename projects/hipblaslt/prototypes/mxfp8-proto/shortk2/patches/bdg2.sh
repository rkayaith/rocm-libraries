#!/bin/bash
# bdg2.sh (in the container): attribution diagnostics (wrong output) at each decode final: E empty, W weights (+ compact
# panel) only, M all loads without LDS reads / MFMAs, L no activation / token-scale loads, A one weight step only
set -e; cd /workspace; o=kernels/dg2; mkdir -p $o
declare -A C=([1152]="K=5120 R=5 S=2 rows=c RC=4 nt=1 xcd=1" [1792]="K=5120 R=7 S=2 rows=c RC=7 nt=1 xcd=1"
  [4096]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1" [5120]="K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1" [8192]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1")
declare -A F=([1152_1]="xpos=2" [1152_4]="xpos=4 xreg=1" [1792_1]="xpos=5" [1792_4]="xpos=2 xreg=1" [4096_1]="xpos=1" [4096_4]="xpos=1"
  [5120_1]="xpos=1" [5120_4]="xpos=2" [8192_1]="xpos=1" [8192_4]="xpos=1")
for k in "${!F[@]}"; do m=${k%_*}; n=${k#*_}
  for d in E:empty W:nolds+nods+nomfma M:nomfma+nods L:nolds A:noa; do
    f=$o/m${m}_n${n}_${d%%:*}.s; python3 patches/gen3.py $f NT=$n ${C[$m]} csa=1 repi=1 rpre=1 ${F[$k]} diag=${d#*:} > /dev/null; python3 patches/hazfix.py $f > /dev/null
  done; done
(cd $o && sha256sum *.s > SHA256SUMS); ls $o/*.s | wc -l
