#!/bin/bash
# build_chain.sh: M=1152/1792 N=32 K=5120 round-8 chain kernels from the round-7 m32 dtv4.s (preshuffle-to-registers final).
set -e
cd "$(dirname "$0")"; K=../kernels/m32; O=../kernels/m32b; mkdir -p $O
S="--seq W0,W1|B0,B1,B2,W2"
python3 spec.py $K/dtv4.s $O/sp.s                                   # specialized-prologue
python3 spec.py $K/dtv4.s $O/kp.s $S                                # + kernarg-preload-loads (2 weight tiles before the kernarg wait)
python3 spec.py $K/dtv4.s $O/kp3.s --early 3                        # (variant: 3 weight tiles before the kernarg wait)
python3 spec.py $K/dtv4.s $O/grid.s $S --pad                        # (diagnostic: FlyDSL split-K grid alone)
python3 spec.py $K/dtv4.s $O/pss.s $S --pad --plain                 # + partial-store-scope
python3 spec.py $K/dtv4.s $O/pr.s $S --pad --plain --pksum          # + parallel-reload staged packed sum
python3 spec.py $K/dtv4.s $O/prs.s $S --pad --plain --pksum --spre --compact   # (variant: + scale-preload)
python3 spec.py $K/dtv4.s $O/pr-trap.s $S --pad --plain --pksum --trap-fallback
sha256sum $O/*.s > $O/SHA256SUMS
# M=1792 (56 tiles, 224 WGs): the XCD-grouped mapping keeps all splits of a tile on one XCD without padding
python3 spec.py $K/dtv4.s $O/pssL.s $S --plain
python3 spec.py $K/dtv4.s $O/prL.s $S --plain --pksum
python3 spec.py $K/dtv4.s $O/prsL.s $S --plain --pksum --spre --compact
sha256sum $O/*.s > $O/SHA256SUMS
# M=1152: 5-way split (4 K tiles per workgroup, grid 200)
python3 spec.py $K/dtv4.s $O/s5.s $S --pad --plain --pksum --splits 5
python3 spec.py $K/dtv4.s $O/s5d.s --seq "W0,W1|B0,B1,W2,B2,W3" --pad --plain --pksum --splits 5
python3 spec.py $K/dtv4.s $O/s5ds.s --seq "W0,W1|B0,B1,W2,B2,W3" --pad --plain --pksum --splits 5 --spre --compact
python3 spec.py $K/dtv4.s $O/s5d-trap.s --seq "W0,W1|B0,B1,W2,B2,W3" --pad --plain --pksum --splits 5 --trap-fallback
sha256sum $O/*.s > $O/SHA256SUMS
