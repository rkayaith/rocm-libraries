#!/bin/bash
# b14.sh: M=8192 N=4 timing-band diagnostic: final without kernarg preload
set -e; cd /workspace; o=kernels/n4; mkdir -p $o
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g c8rnp NT=4 K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1 csa=1 repi=1 nopl=1
