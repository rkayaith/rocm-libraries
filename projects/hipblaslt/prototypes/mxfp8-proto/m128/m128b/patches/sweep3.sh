#!/bin/bash
# sweep 3: ring 4 with scale panels (plain partials)
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw3; mkdir -p $O
P="--plain"
python3 spec128.py $K/c128-x.s $O/r6.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,B3,S3,A2,A3' --ring 4 --ahead 3
python3 spec128.py $K/c128-x.s $O/s1.s $P --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --ring 4 --ahead 3 --spre
python3 spec128.py $K/c128-x.s $O/s2.s $P --seq 'A0,A1|P,B0,B1,B2,A2,B3,A3' --ring 4 --ahead 3 --spre
python3 spec128.py $K/c128-x.s $O/s3.s $P --seq 'A0,A1,A2|P,B0,B1,B2,B3,A3' --ring 4 --ahead 3 --spre
python3 spec128.py $K/c128-x.s $O/s4.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,B3,S3,A2,A3' --ring 4 --ahead 3 --pksum
python3 spec128.py $K/c128-x.s $O/s5.s $P --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --ring 4 --ahead 3 --spre --pksum
python3 spec128.py $K/c128-x.s $O/s6.s $P --seq 'A0,A1|B0,S0,B1,S1,B2,S2,B3,S3,A2,A3' --ring 4 --ahead 3 --rfirst
python3 spec128.py $K/c128-x.s $O/s7.s $P --seq 'A0|P,B0,B1,B2,B3,A1,A2,A3' --ring 4 --ahead 3 --spre
python3 spec128.py $K/c128-x.s $O/s8.s $P --seq 'A0,A1|P,B0,B1,B2,A2' --spre --pksum
