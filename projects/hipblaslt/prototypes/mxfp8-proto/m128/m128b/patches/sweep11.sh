#!/bin/bash
# sweep 11: diagnostics on the final (wrong results, not validated)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128b/sw11; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --ownreg --pairmap --wide --pksum --seq A0,A1|P,B0,B1,B2,B3,A2,A3"
python3 spec128.py $K $O/wd.s $F
for d in mfmalast nomfma noepi nob noa; do python3 spec128.py $K $O/$d.s $F --dx $d; done
