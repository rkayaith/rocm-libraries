#!/bin/bash
# b13.sh: N=32 lds-read-prefetch placement at lb=6 under full rotation
set -e; cd /workspace; o=kernels/n32s; mkdir -p $o
P="python3 patches/fast.py ext/s5120-w2n4.s"
W="m=5120 k=2048 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=2 la=4 lb=6"
g() { local k=$1; shift; $P $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g r1 $W lgp=1 lrp=1
g r2 $W lgp=1 lrp=2
g r1n $W lgp=0 lrp=1
g r2n $W lgp=0 lrp=2
g r1b7 $W lgp=1 lrp=1 lb=7
(cd $o && sha256sum *.s > SHA256SUMS)
