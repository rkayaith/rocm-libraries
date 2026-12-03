#!/bin/bash
# fill-order sweep on spp (plain partials), all 3 stages at entry unless noted
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw1; mkdir -p $O
P="--plain"
python3 spec128.py $K/c128-x.s $O/q1.s $P --seq 'A0,A1|B0,S0,B1,S1,A2,B2,S2'
python3 spec128.py $K/c128-x.s $O/q2.s $P --seq 'A0,A1,A2|B0,S0,B1,S1,B2,S2'
python3 spec128.py $K/c128-x.s $O/q3.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,A2'
python3 spec128.py $K/c128-x.s $O/q4.s $P --seq 'A0,A1|S0,B0,S1,B1,A2,B2,S2'
python3 spec128.py $K/c128-x.s $O/q5.s $P --seq 'A0|B0,S0,A1,B1,S1,A2,B2,S2'
python3 spec128.py $K/c128-x.s $O/q6.s $P --seq 'A0,A1|B0,S0,B1,S1,A2,B2,S2' --rfirst
python3 spec128.py $K/c128-x.s $O/q7.s $P --seq 'A0,A1|B0,S0,B1,S1,A2,B2,S2,A3,B3,S3' --ring 4 --ahead 3
python3 spec128.py $K/c128-x.s $O/q8.s $P --seq 'A0,A1|P,B0,B1,A2,B2' --spre
python3 spec128.py $K/c128-x.s $O/q9.s $P --seq 'A0,A1|B0,S0,B1,S1' --ring 4 --ahead 2
