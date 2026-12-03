#!/bin/bash
# bn1.sh (in the container): N=32 K=1280 kernels (s4096b emitter fast4k.py on its generated base d3.s; hand-patched
# assembly): base = coverage q1 (M=4096, 1 wave) / q2 (M=8192, 2 waves) with all hazscan rules; lb (activation-lookahead)
# sweep; lrp=1 (cross-tile-lds-prefetch). -> kernels/n32/
set -e; cd /workspace; o=kernels/n32; mkdir -p $o
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; echo built $(basename $1); }
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
C="pre=3 aw=post cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 ord=P+B0+B1+B2+A3+B3+A4+B4 strict=1"
q() { local k=$1; shift; $Q $o/$k.s "$@" > /dev/null; hz $o/$k.s; }
for m in 4096 8192; do
  w=1; [[ $m == 8192 ]] && w=2
  q m${m}_0 m=$m waves=$w $C
  for lb in 2 3 4; do q m${m}_lb$lb m=$m waves=$w $C lb=$lb; done
  q m${m}_x m=$m waves=$w $C lrp=1
  for lb in 3 4; do q m${m}_lb${lb}x m=$m waves=$w $C lb=$lb lrp=1; done
done
(cd $o && sha256sum *.s > SHA256SUMS)
