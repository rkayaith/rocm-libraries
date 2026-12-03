#!/bin/bash
# build_final.sh (in the container): chain rows, finals and leave-one-out kernels of the three shapes (hand-written /
# hand-patched assembly), hazfix + hazscan fix, hazscan clean. -> kernels/fin/*.s + SHA256SUMS
set -e; cd /workspace; o=kernels/fin; mkdir -p $o
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; echo built $(basename $1); }
# M=5120 N=32 K=2048: s5120 emitter (fast.py) on the generated 2-wave MT32x32x256 base
F="python3 patches/fast.py ext/s5120-w2n4.s"
W="m=5120 k=2048 pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
f() { local k=$1; shift; $F $o/$k.s $W "$@" > /dev/null; hz $o/$k.s; }
f n32_0_base                       # s5120 c8_fin (coverage f2_m5120 with all hazscan rules)
f n32_1_alook lb=6                 # + activation-lookahead (activation K tiles 6, 7 issued in the loop)
f n32_2_xlds lb=6 lrp=1            # + cross-tile-lds-prefetch (final)
f n32_loo_alook lrp=1              # final without activation-lookahead
# N=4: skinny gen3 (row-slice MFMA, R=8 S=2, grid M/8)
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; hz $o/$k.s; }
B5="NT=4 K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=2"
B8="NT=4 K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1"
g n4a_0_base $B5                   # coverage sk8 (all hazscan rules)
g n4a_1_csa $B5 csa=1              # + AIHPBLAS-5999-compact-scales
g n4a_2_repi $B5 csa=1 repi=1      # + register-epilogue (final)
g n4a_loo_csa $B5 repi=1           # final without compact scales
g n4b_0_base $B8
g n4b_1_csa $B8 csa=1
g n4b_2_repi $B8 csa=1 repi=1
g n4b_loo_csa $B8 repi=1
(cd $o && sha256sum *.s > SHA256SUMS)
