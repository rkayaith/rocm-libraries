#!/bin/bash
# sweep 9: designated reducer, poll scope
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw9; mkdir -p $O
B="--plain --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --ring 4 --ahead 3 --spre --pksum --rfirst --ownreg --pairmap --wide"
python3 spec128.py $K/c128-x.s $O/r1.s $B --reducer --poll sc1
python3 spec128.py $K/c128-x.s $O/r2.s $B --reducer --poll sc1 --poll-sleep 1
python3 spec128.py $K/c128-x.s $O/r3.s $B --reducer --poll sc0
