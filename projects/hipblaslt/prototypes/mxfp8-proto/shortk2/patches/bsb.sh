#!/bin/bash
# bsb.sh (in the container): token-scale gather (sbg=1) on csa+repi+rpre (_3 -> _3g) and on the best load-order candidates
set -e; cd /workspace; o=kernels/d
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
declare -A C=([1152]="K=5120 R=5 S=2 rows=c RC=4 xcd=1" [1792]="K=5120 R=7 S=2 rows=c RC=7 xcd=1" [4096]="K=1280 R=8 S=2 rows=c RC=8 xcd=1" [5120]="K=2048 R=8 S=2 rows=c RC=8 xcd=1" [8192]="K=1280 R=8 S=2 rows=c RC=8 xcd=1")
declare -A X0=([1152]=2 [1792]=2 [4096]=1 [5120]=2 [8192]=1)
g() { local m=$1 n=$2 tag=$3; shift 3; python3 patches/gen3.py $o/m${m}_n${n}_$tag.s NT=$n ${C[$m]} csa=1 repi=1 rpre=1 sbg=1 "$@" > /dev/null; hz $o/m${m}_n${n}_$tag.s; echo built m${m}_n${n}_$tag; }
for m in 1152 1792 4096 5120 8192; do for n in 1 4; do g $m $n 3g nt=1 xpos=${X0[$m]}; done; done
for n in 1 4; do g 1792 $n x6g nt=1 xpos=6; g 1792 $n x4g nt=1 xpos=4; g 8192 $n x2sg nt=sc1 xpos=2; g 8192 $n x1sg nt=sc1 xpos=1; g 5120 $n x1g nt=1 xpos=1; done
