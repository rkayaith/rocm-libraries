#!/bin/bash
# bloo.sh (in the container): leave-one-out kernels of the provisional finals
set -e; cd /workspace; o=kernels/d; n32=kernels/n32
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; echo built $(basename $1); }
declare -A C=([1792]="K=5120 R=7 S=2 rows=c RC=7 xcd=1 nt=1" [5120]="K=2048 R=8 S=2 rows=c RC=8 xcd=1 nt=1")
g() { local m=$1 n=$2 tag=$3; shift 3; python3 patches/gen3.py $o/m${m}_n${n}_$tag.s NT=$n ${C[$m]} "$@" > /dev/null; hz $o/m${m}_n${n}_$tag.s; }
g 1792 1 x5lcp xpos=5 repi=1 rpre=1; g 1792 1 x5lr xpos=5 csa=1
g 1792 4 x4lcp xpos=4 repi=1 rpre=1; g 1792 4 x4lr xpos=4 csa=1
g 5120 1 x1lcp xpos=1 repi=1 rpre=1; g 5120 1 x1lr xpos=1 csa=1
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
B="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 strict=1 aw=post pre=2"
q() { local k=$1; shift; $Q $n32/$k.s "$@" > /dev/null; hz $n32/$k.s; }
q m8192_p2cnl m=8192 waves=2 $B lrp=1 ord=P+B0+A2+B1+A3+B2+A4+B3+B4      # final without activation-lookahead
q m8192_p2cnx m=8192 waves=2 $B lb=3 ord=P+B0+A2+B1+A3+B2+A4             # final without cross-tile-lds-prefetch
q m4096_p2dnl m=4096 waves=1 $B lrp=1 ord=P+B0+B1+A2+A3+B2+A4+B3+B4
q m4096_p2dnx m=4096 waves=1 $B lb=3 ord=P+B0+B1+A2+A3+B2+A4
q m8192_lb3 m=8192 waves=2 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 strict=1 aw=post pre=3 ord=P+B0+B1+B2+A3+B3+A4+B4 lb=3 > /dev/null || true
