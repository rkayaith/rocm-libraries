#!/bin/bash
# bacc.sh (in the container): split-accumulator (acc2=1) on every final; xmask (+ bnan validation diag) at N=4 K=5120
set -e; cd /workspace; o=kernels/d
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
declare -A C=([1152]="K=5120 R=5 S=2 rows=c RC=4 nt=1 xcd=1" [1792]="K=5120 R=7 S=2 rows=c RC=7 nt=1 xcd=1"
  [4096]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1" [5120]="K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1" [8192]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1")
declare -A F=([1152_1]="xpos=2" [1152_4]="xpos=4 xreg=1" [1792_1]="xpos=5" [1792_4]="xpos=2 xreg=1" [4096_1]="xpos=1" [4096_4]="xpos=1"
  [5120_1]="xpos=1" [5120_4]="xpos=2" [8192_1]="xpos=1" [8192_4]="xpos=1")
for k in "${!F[@]}"; do m=${k%_*}; n=${k#*_}
  python3 patches/gen3.py $o/m${m}_n${n}_fa.s NT=$n ${C[$m]} csa=1 repi=1 rpre=1 ${F[$k]} acc2=1 > /dev/null; hz $o/m${m}_n${n}_fa.s
done
for k in 1152_4 1792_4; do m=${k%_*}; n=${k#*_}
  python3 patches/gen3.py $o/m${m}_n${n}_fm.s NT=$n ${C[$m]} csa=1 repi=1 rpre=1 ${F[$k]} xmask=1 > /dev/null; hz $o/m${m}_n${n}_fm.s
  python3 patches/gen3.py $o/m${m}_n${n}_fmnan.s NT=$n ${C[$m]} csa=1 repi=1 rpre=1 ${F[$k]} xmask=1 diag=bnan > /dev/null; hz $o/m${m}_n${n}_fmnan.s
  python3 patches/gen3.py $o/m${m}_n${n}_fam.s NT=$n ${C[$m]} csa=1 repi=1 rpre=1 ${F[$k]} xmask=1 acc2=1 > /dev/null; hz $o/m${m}_n${n}_fam.s
done; echo ok
