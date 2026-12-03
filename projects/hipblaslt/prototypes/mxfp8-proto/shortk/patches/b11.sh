#!/bin/bash
# b11.sh: N=4 csa kernels: cache policy / XCD grouping / activation pad sweeps
set -e; cd /workspace; o=kernels/n4; mkdir -p $o
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
B5="NT=4 K=2048 R=8 S=2 rows=c RC=8 xpos=2 csa=1"
B8="NT=4 K=1280 R=8 S=2 rows=c RC=8 xpos=1 csa=1"
g c5xc0 $B5 nt=1 xcd=0
g c5sc1 $B5 nt=sc1 xcd=1
g c5nt0 $B5 nt=0 xcd=1
g c5np $B5 nt=1 xcd=1 xpad=0
g c8xc0 $B8 nt=1 xcd=0
g c8sc1 $B8 nt=sc1 xcd=1
g c8np $B8 nt=1 xcd=1 xpad=0
(cd $o && sha256sum *.s > SHA256SUMS)
