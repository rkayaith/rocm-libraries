#!/bin/bash
# b12.sh: N=4 csa kernels + register epilogue (repi=1)
set -e; cd /workspace; o=kernels/n4; mkdir -p $o
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      cp $o/$k.s $o/$k.m0.s; python3 patches/hazscan.py fix $o/$k.m0.s $o/$k.s > /dev/null; rm $o/$k.m0.s
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g c5r NT=4 K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=2 csa=1 repi=1
g c8r NT=4 K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1 csa=1 repi=1
(cd $o && sha256sum *.s > SHA256SUMS)
