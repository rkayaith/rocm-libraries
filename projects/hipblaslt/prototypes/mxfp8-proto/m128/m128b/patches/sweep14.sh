#!/bin/bash
# sweep 14: final BF16 store cache bits
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128b/sw14; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --ownreg --pairmap --wide --pksum --seq A0,A1|P,B0,B1,B2,B3,A2,A3"
python3 spec128.py $K $O/wd.s $F
python3 spec128.py $K $O/o0.s $F --obits ''
python3 spec128.py $K $O/o1.s $F --obits sc1
python3 spec128.py $K $O/o2.s $F --obits 'sc0 sc1'
python3 spec128.py $K $O/o3.s $F --obits 'nt sc0 sc1'
