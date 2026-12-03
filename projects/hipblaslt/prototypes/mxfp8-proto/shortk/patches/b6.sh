#!/bin/bash
# b6.sh: N=32 diagnostics (wrong output) at the f2 final and b20, under full rotation
set -e; cd /workspace; o=kernels/dg; mkdir -p $o
P="python3 patches/fast.py ext/s5120-w2n4.s"
W2="m=5120 k=2048 pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
g() { local k=$1; shift; $P $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s; echo built $k; }
g n32A $W2 dno=A
g n32B $W2 dno=B
g n32AB $W2 dno=AB
g n32E $W2 empty=1
g n32U $W2 units=5 grid=256
g b20B $W2 b20=1 dno=B
g b20A $W2 b20=1 dno=A
g n32U5g160 $W2 units=5 grid=160
g n32U4g160 $W2 units=4 grid=160
g n32U6g160 $W2 units=6 grid=160
g n32U4g256 $W2 units=4 grid=256
g n32nomf $W2 nomf=1
g n32nomfA $W2 nomf=1 dno=A
g n32nomfB $W2 nomf=1 dno=B
