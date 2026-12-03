#!/bin/bash
# b10.sh: N=32 issue-order / cache-policy sweep at lb=6 under full rotation
set -e; cd /workspace; o=kernels/n32s; mkdir -p $o
P="python3 patches/fast.py ext/s5120-w2n4.s"
W="m=5120 k=2048 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 pre=2 la=4 lb=6"
g() { local k=$1; shift; $P $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g o1 $W ord=P+B0+A2+B1+A3+B2+B3+B4+B5
g o2 $W ord=B0+P+A2+B1+A3+B2+B3+B4+B5
g o3 $W ord=P+B0+B1+A2+B2+A3+B3+B4+B5
g o4 $W ord=A2+A3+P+B0+B1+B2+B3+B4+B5
g wsc1 $W wpol=nt_sc1
g wsc0 $W wpol=nt_sc0
g bnt $W bpol=nt
g bsc0 $W bpol=sc0
(cd $o && sha256sum *.s > SHA256SUMS)
