#!/bin/bash
# sweep 5: own partial in registers; 5-way split (grid 200)
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw5; mkdir -p $O
B="--plain --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --ring 4 --ahead 3 --spre --pksum --rfirst"
python3 spec128.py $K/c128-x.s $O/t1.s $B
python3 spec128.py $K/c128-x.s $O/o1.s $B --ownreg
python3 spec128.py $K/c128-x.s $O/f5.s $B --splits 5
python3 spec128.py $K/c128-x.s $O/f5o.s $B --splits 5 --ownreg
python3 spec128.py $K/c128-x.s $O/f5trap.s $B --splits 5 --ownreg --trap
python3 spec128.py $K/c128-x.s $O/f5neg.s $B --splits 5 --ownreg --neg
python3 spec128.py $K/c128-x.s $O/o1trap.s $B --ownreg --trap
