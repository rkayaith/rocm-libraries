#!/bin/bash
# m128c sweep 2: flag-in-data split exchange (fpoll)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw2; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3"
python3 spec128.py $K $O/wd.s $F --pksum --ownreg --wide
python3 spec128.py $K $O/drw.s $F --dred --dwide
python3 spec128.py $K $O/fp.s $F --dred --dwide --fpoll
python3 spec128.py $K $O/fp1.s $F --dred --dwide --fpoll --rbits sc1
python3 spec128.py $K $O/fps.s $F --dred --dwide --fpoll --dpoll-sleep 1
python3 spec128.py $K $O/fp-trap.s $F --dred --dwide --fpoll --trap
python3 spec128.py $K $O/fp-neg.s $F --dred --dwide --fpoll --neg
(cd $O && sha256sum *.s > SHA256SUMS)
