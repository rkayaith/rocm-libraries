#!/bin/bash
# b3.sh: gen3 + csa=1 (AIHPBLAS-5999-compact-scales) at M=5120 K=2048 and M=8192 K=1280, N=4
set -e; cd /workspace; o=kernels/n4; mkdir -p $o
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g c5 NT=4 K=2048 R=8 S=2 rows=c RC=8 nt=1 xpos=2 xcd=1 csa=1
g c8 NT=4 K=1280 R=8 S=2 rows=c RC=8 nt=1 xpos=1 xcd=1 csa=1
(cd $o && sha256sum *.s > SHA256SUMS)
