#!/bin/bash
# sweep 7: interleaved partial stores, refill order, workgroup arrival, LDS-staged output (on pmwd)
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw7; mkdir -p $O
B="--plain --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --ring 4 --ahead 3 --spre --pksum --rfirst --ownreg --pairmap"
python3 spec128.py $K/c128-x.s $O/pmwd.s $B --wide
python3 spec128.py $K/c128-x.s $O/ilv.s $B --wide --ilv
python3 spec128.py $K/c128-x.s $O/ba.s $B --wide --refill-ba
python3 spec128.py $K/c128-x.s $O/wga.s $B --wide --wgarr
python3 spec128.py $K/c128-x.s $O/stg.s $B --wgarr --stage
python3 spec128.py $K/c128-x.s $O/stgtrap.s $B --wgarr --stage --trap
python3 spec128.py $K/c128-x.s $O/stgneg.s $B --wgarr --stage --neg
