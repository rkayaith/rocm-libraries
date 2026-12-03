#!/bin/bash
# sweep 4: rfirst on the best ring-4 panel kernel; scales to registers with a 5-stage ring (whole split in flight)
set -e
cd "$(dirname "$0")"; K=../kernels/m128; O=../kernels/m128b/sw4; mkdir -p $O
P="--plain"
python3 spec128.py $K/c128-x.s $O/s5.s $P --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --ring 4 --ahead 3 --spre --pksum
python3 spec128.py $K/c128-x.s $O/t1.s $P --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --ring 4 --ahead 3 --spre --pksum --rfirst
python3 spec128.py $K/c128-x.s $O/t2.s $P --seq 'A0,A1|Q0,B0,Q1,B1,Q2,B2,Q3,B3,A2,A3' --ring 4 --ahead 3 --sreg --pksum
python3 spec128.py $K/c128-x.s $O/t3.s $P --seq 'A0,A1|Q0,B0,Q1,B1,Q2,B2,Q3,B3,Q4,B4,A2,A3,A4' --ring 5 --ahead 4 --sreg --pksum
python3 spec128.py $K/c128-x.s $O/t4.s $P --seq 'A0,A1|Q0,B0,Q1,B1,Q2,B2,Q3,B3,A2,A3,Q4,B4,A4' --ring 5 --ahead 4 --sreg --pksum
python3 spec128.py $K/c128-x.s $O/t5.s $P --seq 'A0,A1|Q0,B0,Q1,B1,Q2,B2,Q3,B3,A2,A3' --ring 5 --ahead 4 --sreg --pksum
python3 spec128.py $K/c128-x.s $O/t6.s $P --seq 'A0,A1|Q0,B0,Q1,B1,Q2,B2,Q3,B3,Q4,B4,A2,A3,A4' --ring 5 --ahead 4 --sreg --pksum --rfirst
