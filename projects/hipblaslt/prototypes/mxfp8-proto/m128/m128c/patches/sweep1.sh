#!/bin/bash
# m128c sweep 1: distributed split reduction (dred) vs the m128b final (wd)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw1; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3"
python3 spec128.py $K $O/wd.s $F --pksum --ownreg --wide
python3 spec128.py $K $O/dr.s $F --dred
python3 spec128.py $K $O/drw.s $F --dred --dwide
python3 spec128.py $K $O/drl.s $F --dred --dpoll sc1
python3 spec128.py $K $O/drw-trap.s $F --dred --dwide --trap
python3 spec128.py $K $O/drw-neg.s $F --dred --dwide --neg
(cd $O && sha256sum *.s > SHA256SUMS)
