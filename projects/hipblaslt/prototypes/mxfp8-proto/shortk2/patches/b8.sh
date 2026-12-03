#!/bin/bash
# b8.sh: N=32 f2 schedule sweep under full rotation (weights at entry / lookahead, activation lookahead, loader waves)
set -e; cd /workspace; o=kernels/n32s; mkdir -p $o
P="python3 patches/fast.py ext/s5120-w2n4.s"
W="m=5120 k=2048 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
g() { local k=$1; shift; $P $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g p2l5 $W pre=2 la=5
g p2l6 $W pre=2 la=6
g p2l8 $W pre=2 la=8
g p3l6 $W pre=3 la=6
g p4l8 $W pre=4 la=8
g p2l4b4 $W pre=2 la=4 lb=4
g p2l4b6 $W pre=2 la=4 lb=6
g ldw $W pre=2 la=4 ldw=1
g kr $W pre=2 la=4 krot=1
g krb6 $W pre=2 la=4 krot=1 lb=6
g krb4 $W pre=2 la=4 krot=1 lb=4
g krl5 $W pre=2 la=5 krot=1
(cd $o && sha256sum *.s > SHA256SUMS)
