#!/bin/bash
# fill-order sweep 2 around q3 = 'A0,A1|B0,S0,B1,S1,B2,S2,A2' (plain partials)
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw2; mkdir -p $O
P="--plain"
python3 spec128.py $K/c128-x.s $O/q3.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,A2'
python3 spec128.py $K/c128-x.s $O/r3.s $P --seq 'A0,A1|S0,B0,S1,B1,S2,B2,A2'
python3 spec128.py $K/c128-x.s $O/r4.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,A2' --rfirst
python3 spec128.py $K/c128-x.s $O/r5.s $P --seq 'A0,A1|P,B0,B1,B2,A2' --spre
python3 spec128.py $K/c128-x.s $O/r6.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,B3,S3,A2,A3' --ring 4 --ahead 3
python3 spec128.py $K/c128-x.s $O/r8.s $P --seq 'A0|B0,S0,B1,S1,B2,S2,A1,A2'
python3 spec128.py $K/c128-x.s $O/r9.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,A2' --pksum
python3 spec128.py $K/c128-x.s $O/r10.s $P --seq 'A0,A1|P,B0,B1,B2,A2' --spre --pksum
python3 spec128.py $K/c128-x.s $O/r11.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,B3,S3,A2' --ring 4 --ahead 3
