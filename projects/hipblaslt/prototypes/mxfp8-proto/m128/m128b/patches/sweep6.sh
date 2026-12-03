#!/bin/bash
# sweep 6: XCD pair map (grid 192), 16-byte output stores
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw6; mkdir -p $O
B="--plain --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --ring 4 --ahead 3 --spre --pksum --rfirst --ownreg"
python3 spec128.py $K/c128-x.s $O/o1.s $B
python3 spec128.py $K/c128-x.s $O/pm.s $B --pairmap
python3 spec128.py $K/c128-x.s $O/wd.s $B --wide
python3 spec128.py $K/c128-x.s $O/pmwd.s $B --pairmap --wide
python3 spec128.py $K/c128-x.s $O/pmwdtrap.s $B --pairmap --wide --trap
python3 spec128.py $K/c128-x.s $O/pmwdneg.s $B --pairmap --wide --neg
