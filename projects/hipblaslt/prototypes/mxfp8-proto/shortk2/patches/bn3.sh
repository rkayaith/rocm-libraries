#!/bin/bash
# bn3.sh (in the container): N=32 K=1280 sweeps at lb=3 lrp=1: prologue issue order (o1..o3), weight tiles before the
# kernarg wait (p2, p4), weight cache policy (wsc1), weight tile issued before the wait (awpre) -> kernels/n32/
set -e; cd /workspace; o=kernels/n32
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
B="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 strict=1 lb=3 lrp=1"
q() { local k=$1; shift; $Q $o/$k.s "$@" > /dev/null; hz $o/$k.s; }
for m in 4096 8192; do w=1; [[ $m == 8192 ]] && w=2
  q m${m}_o1 m=$m waves=$w $B pre=3 aw=post ord=P+B0+A3+B1+A4+B2
  q m${m}_o2 m=$m waves=$w $B pre=3 aw=post ord=P+B0+B1+A3+B2+A4
  q m${m}_o3 m=$m waves=$w $B pre=3 aw=post ord=A3+A4+P+B0+B1+B2
  q m${m}_p2 m=$m waves=$w $B pre=2 aw=post ord=P+B0+B1+A2+B2+A3+A4
  q m${m}_p4 m=$m waves=$w $B pre=4 aw=post ord=P+B0+B1+B2+A4
  q m${m}_wsc1 m=$m waves=$w $B pre=3 aw=post ord=P+B0+B1+B2+A3+B3+A4+B4 wpol=nt_sc1
  q m${m}_awpre m=$m waves=$w $B pre=3 aw=pre ord=P+B0+B1+B2+A3+B3+A4+B4
done; echo ok
