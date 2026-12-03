#!/bin/bash
# sweep 8: designated reducer (beyond FlyDSL)
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw8; mkdir -p $O
B="--plain --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --ring 4 --ahead 3 --spre --pksum --rfirst --ownreg --pairmap --wide"
python3 spec128.py $K/c128-x.s $O/pmwd.s $B
python3 spec128.py $K/c128-x.s $O/red.s $B --reducer
python3 spec128.py $K/c128-x.s $O/redtrap.s $B --reducer --trap
python3 spec128.py $K/c128-x.s $O/redneg.s $B --reducer --neg
