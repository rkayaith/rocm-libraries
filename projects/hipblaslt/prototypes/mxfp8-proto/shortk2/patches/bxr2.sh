#!/bin/bash
# bxr2.sh (in the container): xpos with activation-registers at N=4 K=5120; leave-one-out kernels of the xreg finals
set -e; cd /workspace; o=kernels/d
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
declare -A C=([1152]="K=5120 R=5 S=2 rows=c RC=4 xcd=1 nt=1" [1792]="K=5120 R=7 S=2 rows=c RC=7 xcd=1 nt=1")
g() { local m=$1 n=$2 tag=$3; shift 3; python3 patches/gen3.py $o/m${m}_n${n}_$tag.s NT=$n ${C[$m]} "$@" > /dev/null; hz $o/m${m}_n${n}_$tag.s; }
for m in 1152 1792; do
  for x in 1 4 6; do g $m 4 x${x}r csa=1 repi=1 rpre=1 xreg=1 xpos=$x; done
  g $m 4 3rlcp repi=1 rpre=1 xreg=1 xpos=2      # xreg final without compact scales
  g $m 4 3rlr csa=1 xreg=1 xpos=2               # xreg final without register-epilogue
done; echo ok
g 1152 4 x4rlcp repi=1 rpre=1 xreg=1 xpos=4
g 1152 4 x4rlr csa=1 xreg=1 xpos=4
echo ok2
