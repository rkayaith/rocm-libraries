#!/bin/bash
# b4.sh: csa kernels, weight steps issued before the activation loads (xpos) sweep + diagnostics at the csa kernel
set -e; cd /workspace; o=kernels/n4; mkdir -p $o kernels/dg
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
B5="NT=4 K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1 csa=1"
B8="NT=4 K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 csa=1"
for x in 0 1 3 4 8; do g c5x$x $B5 xpos=$x; done
for x in 0 2 3 5; do g c8x$x $B8 xpos=$x; done
o=kernels/dg
g c5wonly $B5 xpos=2 diag=nolds+nosa+nods+nomfma
g c5nolds $B5 xpos=2 diag=nolds
g c5nomf $B5 xpos=2 diag=nomfma+nods
(cd kernels/n4 && sha256sum *.s > SHA256SUMS)
