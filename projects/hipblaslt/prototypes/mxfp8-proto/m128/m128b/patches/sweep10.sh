#!/bin/bash
# sweep 10: variants of the final (chain/wd.s)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128b/sw10; mkdir -p $O
F='--plain --ring 4 --ahead 3 --spre --rfirst --ownreg --pairmap --wide'
python3 spec128.py $K $O/wd.s   $F --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --pksum
python3 spec128.py $K $O/np.s   $F --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3'
python3 spec128.py $K $O/ilv.s  $F --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --pksum --ilv
python3 spec128.py $K $O/a1.s   $F --seq 'A0|P,B0,A1,B1,B2,B3,A2,A3' --pksum
python3 spec128.py $K $O/b3.s   $F --seq 'A0,A1|P,B0,B1,B2,A2,B3,A3' --pksum
