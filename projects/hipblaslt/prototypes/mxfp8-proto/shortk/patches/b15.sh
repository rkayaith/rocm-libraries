#!/bin/bash
# b15.sh: load-removal / compute-removal diagnostics (wrong output) at the three finals
set -e; cd /workspace; o=kernels/dgf; mkdir -p $o
F="python3 patches/fast.py ext/s5120-w2n4.s"
W="m=5120 k=2048 pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 lb=6 lrp=1"
f() { local k=$1; shift; $F $o/$k.s $W "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null; echo built $k; }
f n32E empty=1
f n32AB dno=AB
f n32A dno=A
f n32B dno=B
f n32M nomf=1
f n32MA nomf=1 dno=A
f n32MB nomf=1 dno=B
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null; echo built $k; }
for p in a b; do
  [[ $p == a ]] && B="NT=4 K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=2 csa=1 repi=1" || B="NT=4 K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1 csa=1 repi=1"
  g n4${p}E $B diag=empty
  g n4${p}W $B diag=nolds+nods+nomfma        # weights (+ panel) only
  g n4${p}L $B diag=nolds                    # no activation / token-scale loads
  g n4${p}M $B diag=nomfma+nods              # no LDS reads, no MFMAs
  g n4${p}A $B diag=noa                      # one weight step only
done
