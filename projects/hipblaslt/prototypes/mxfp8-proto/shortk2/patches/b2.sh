#!/bin/bash
# b2.sh: diagnostics (wrong output) of the M=5120 N=4 K=2048 sk8 kernel (gen3 R=8 S=2 grid 640) and M=8192 sk8
set -e; cd /workspace; o=kernels/dg; mkdir -p $o
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null; echo built $k; }
B5="NT=4 K=2048 R=8 S=2 rows=c RC=8 nt=1 xpos=2 xcd=1"
g sk8 $B5
cmp <(grep -v '^//' $o/sk8.s) <(grep -v '^//' kernels/base/m5120_n4_r8.s) && echo "sk8 rebuild == base"
g e5 $B5 diag=empty
g noa5 $B5 diag=noa
g nolds5 $B5 diag=nolds
g nosa5 $B5 diag=nosa
g nomf5 $B5 diag=nomfma+nods
g wonly5 $B5 diag=nolds+nosa+nods+nomfma
B8="NT=4 K=1280 R=8 S=2 rows=c RC=8 nt=1 xpos=1 xcd=1"
g sk8_8 $B8
cmp <(grep -v '^//' $o/sk8_8.s) <(grep -v '^//' kernels/base/m8192_n4_r8.s) && echo "sk8_8 rebuild == base"
g e8 $B8 diag=empty
g noa8 $B8 diag=noa
g wonly8 $B8 diag=nolds+nosa+nods+nomfma
