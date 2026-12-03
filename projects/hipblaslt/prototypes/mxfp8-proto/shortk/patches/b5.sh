#!/bin/bash
# b5.sh: N=32 M=5120 K=2048 kernels from fast.py (s5120 emitter) on the generated 2-wave base: final rebuild check, b20
set -e; cd /workspace; o=kernels/n32; mkdir -p $o
P="python3 patches/fast.py ext/s5120-w2n4.s"
W2="m=5120 k=2048 pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
g() { local k=$1; shift; $P $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; python3 patches/hazscan.py scan $o/$k.s | tail -3; exit 1; }; echo built $k; }
g f2 $W2
$P $o/f2m0.s $W2 > /dev/null; python3 patches/hazfix.py $o/f2m0.s > /dev/null; cmp $o/f2m0.s kernels/base/f2_m5120.s && echo "f2 (M0 fix only) rebuild == base"; rm $o/f2m0.s
g b20 $W2 b20=1
(cd $o && sha256sum *.s > SHA256SUMS)
