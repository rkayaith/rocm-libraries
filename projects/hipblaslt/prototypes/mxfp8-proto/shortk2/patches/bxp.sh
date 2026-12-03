#!/bin/bash
# bxp.sh (in the container): at csa+repi+rpre (_3): xpos sweep (x<N>) and weight cache policy (wsc1 = nt sc1) per shape
set -e; cd /workspace; o=kernels/d
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
declare -A C=(
  [1152]="K=5120 R=5 S=2 rows=c RC=4 xcd=1"
  [1792]="K=5120 R=7 S=2 rows=c RC=7 xcd=1"
  [4096]="K=1280 R=8 S=2 rows=c RC=8 xcd=1"
  [5120]="K=2048 R=8 S=2 rows=c RC=8 xcd=1"
  [8192]="K=1280 R=8 S=2 rows=c RC=8 xcd=1")
declare -A XP=([1152]="1 3 4 6" [1792]="1 3 4 6" [4096]="0 2 3" [5120]="1 3 4" [8192]="0 2 3")
declare -A X0=([1152]=2 [1792]=2 [4096]=1 [5120]=2 [8192]=1)
for m in ${MS:-1152 1792 4096 5120 8192}; do for n in 1 4; do
  for x in ${XP[$m]}; do python3 patches/gen3.py $o/m${m}_n${n}_x$x.s NT=$n ${C[$m]} nt=1 xpos=$x csa=1 repi=1 rpre=1 > /dev/null; hz $o/m${m}_n${n}_x$x.s; done
  python3 patches/gen3.py $o/m${m}_n${n}_wsc1.s NT=$n ${C[$m]} nt=sc1 xpos=${X0[$m]} csa=1 repi=1 rpre=1 > /dev/null; hz $o/m${m}_n${n}_wsc1.s
done; done; echo ok
