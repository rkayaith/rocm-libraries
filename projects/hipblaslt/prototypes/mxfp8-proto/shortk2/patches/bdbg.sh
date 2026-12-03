#!/bin/bash
# bdbg.sh: N=4 RC=2 failure isolation at M=1792 (R=2 S=2 RC=2 grid 896)
set -e; cd /workspace; o=kernels/d
mk() { local tag=$1 G=$2; shift 2; python3 patches/gen3.py $o/m1792_n4_$tag.s NT=4 K=5120 nt=1 xpos=2 "$@" > /dev/null; python3 patches/hazfix.py $o/m1792_n4_$tag.s >/dev/null; echo $G > $o/m1792_n4_$tag.grid; }
mk t1 896 R=2 S=2 rows=c RC=2 xcd=1 csa=1                  # no repi
mk t2p 896 R=2 S=2 rows=c RC=2 xcd=1                       # no csa (plain layout), no repi
mk t3p 896 R=2 S=2 rows=c RC=2 xcd=0                       # no xcd
mk t4p 448 R=4 S=2 rows=c RC=4 xcd=1                       # RC=4 reference (passes with csa)
mk t5p 896 R=2 S=4 rows=c RC=2 xcd=1
mk t6p 448 R=2 S=4 rows=s RC=2 xcd=1                       # strided rows, 448 WGs x 4 rows? (R=2: 896 rows) -> invalid, skip
mk t7p 1792 R=1 S=4 rows=c RC=1 xcd=1
mk t8p 896 R=2 S=2 rows=c RC=2 xcd=1 amask=0
mk t9p 896 R=2 S=4 rows=c RC=2 xcd=1 amask=0
