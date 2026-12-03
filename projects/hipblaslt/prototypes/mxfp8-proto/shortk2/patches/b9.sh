#!/bin/bash
# b9.sh: activation-lookahead sweep under full rotation (N=32)
set -e; cd /workspace; o=kernels/n32s; mkdir -p $o
P="python3 patches/fast.py ext/s5120-w2n4.s"
W="m=5120 k=2048 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
g() { local k=$1; shift; $P $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g b5 $W pre=2 la=4 lb=5
g b7 $W pre=2 la=4 lb=7
g b6pre $W pre=2 la=4 lb=6 bo=pre
g b5pre $W pre=2 la=4 lb=5 bo=pre
g b6l3 $W pre=2 la=3 lb=6
g b6p3 $W pre=3 la=4 lb=6
g b6p1 $W pre=1 la=4 lb=6
g b3 $W pre=2 la=4 lb=3
(cd $o && sha256sum *.s > SHA256SUMS)
