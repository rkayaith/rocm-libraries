#!/bin/bash
# bd1.sh (in the container): decode N=1/N=4 chain kernels for all five (M, K) (gen3, hand-written assembly):
# base (coverage sk/sk8 options, all hazscan rules), + csa (AIHPBLAS-5999-compact-scales, generalized panel slots),
# + repi (register-epilogue, generalized to odd R / extra row). -> kernels/d/
set -e; cd /workspace; o=kernels/d; mkdir -p $o
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; echo built $(basename $1); }
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; hz $o/$k.s; }
declare -A C=(
  [1152]="K=5120 R=5 S=2 rows=c RC=4 nt=1 xcd=1 xpos=2"
  [1792]="K=5120 R=7 S=2 rows=c RC=7 nt=1 xcd=1 xpos=2"
  [4096]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1"
  [5120]="K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=2"
  [8192]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1")
for m in ${MS:-1152 1792 4096 5120 8192}; do for n in ${NS:-1 4}; do
  g m${m}_n${n}_0 NT=$n ${C[$m]}
  g m${m}_n${n}_1 NT=$n ${C[$m]} csa=1
  g m${m}_n${n}_2 NT=$n ${C[$m]} csa=1 repi=1
  g m${m}_n${n}_3 NT=$n ${C[$m]} csa=1 repi=1 rpre=1
  g m${m}_n${n}_lcp NT=$n ${C[$m]} repi=1 rpre=1                 # final without compact scales (leave-one-out)
done; done
(cd $o && sha256sum *.s > SHA256SUMS)
