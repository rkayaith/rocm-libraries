#!/bin/bash
# build.sh: round-8 M=1152 N=128 K=5120 kernels from the round-7 chain final c128-x.s (xcd-grouping row).
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b; mkdir -p $O
python3 spec128.py $K/c128-x.s $O/sp.s                       # specialized-prologue (full fast path, chain semantics)
python3 spec128.py $K/c128-x.s $O/sp-trap.s --trap
python3 spec128.py $K/c128-x.s $O/sp-neg.s --neg
python3 spec128.py $K/c128-x.s $O/spp.s --plain               # + partial-store-scope
python3 spec128.py $K/c128-x.s $O/sppk.s --plain --pksum      # + staged packed sum
python3 spec128.py $K/c128-x.s $O/sppks.s --plain --pksum --spre   # + scale-preload
sha256sum $O/*.s > $O/SHA256SUMS
# experiments on spp
P="--plain"
python3 spec128.py $K/c128-x.s $O/kp2.s $P --seq 'A0,A1|B0,S0,B1,S1'            # 2 weight tiles before the kernarg wait
python3 spec128.py $K/c128-x.s $O/f3.s $P --seq 'A0|B0,S0,A1,B1,S1,A2,B2,S2'    # all 3 stages filled at entry
python3 spec128.py $K/c128-x.s $O/kp2f3.s $P --seq 'A0,A1|B0,S0,B1,S1,A2,B2,S2'
python3 spec128.py $K/c128-x.s $O/r4.s $P --ring 4 --ahead 3                     # FlyDSL nb4: 3 tiles in flight
python3 spec128.py $K/c128-x.s $O/rf.s $P --rfirst                               # LDS reads before the refill issue
sha256sum $O/*.s > $O/SHA256SUMS
