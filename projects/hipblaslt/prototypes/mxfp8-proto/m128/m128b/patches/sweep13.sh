#!/bin/bash
# sweep 13: partial store / reload cache bits on the final
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128b/sw13; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --ownreg --pairmap --wide --pksum --seq A0,A1|P,B0,B1,B2,B3,A2,A3"
python3 spec128.py $K $O/wd.s $F
python3 spec128.py $K $O/pnt.s $F --pbits nt
python3 spec128.py $K $O/psc1.s $F --pbits sc1
python3 spec128.py $K $O/pntsc1.s $F --pbits 'nt sc1'
python3 spec128.py $K $O/r1.s $F --rbits sc1
python3 spec128.py $K $O/so-nt.s $F --pbits nt --dx storeonly
python3 spec128.py $K $O/so-sc1.s $F --pbits sc1 --dx storeonly
python3 spec128.py $K $O/so.s $F --dx storeonly
