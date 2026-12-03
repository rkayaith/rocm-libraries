#!/bin/bash
# bn4.sh (in the container): N=32 prologue-order candidates around p2 / o2 (lb=3 lrp=1)
set -e; cd /workspace; o=kernels/n32
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
B="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 strict=1 lb=3 lrp=1 aw=post"
q() { local k=$1; shift; $Q $o/$k.s "$@" > /dev/null; hz $o/$k.s; echo built $k; }
for m in 4096 8192; do w=1; [[ $m == 8192 ]] && w=2
  q m${m}_p2c m=$m waves=$w $B pre=2 ord=P+B0+A2+B1+A3+B2+A4
  q m${m}_p2d m=$m waves=$w $B pre=2 ord=P+B0+B1+A2+A3+B2+A4
  q m${m}_o4 m=$m waves=$w $B pre=3 ord=P+B0+A3+B1+B2+A4
  q m${m}_p1 m=$m waves=$w $B pre=1 ord=P+B0+A1+B1+A2+B2+A3+A4
done
