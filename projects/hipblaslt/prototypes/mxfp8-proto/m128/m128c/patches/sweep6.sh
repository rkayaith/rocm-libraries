#!/bin/bash
# m128c sweep 6: new base (max1 encoding, plain output stores) + residency diagnostic
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw6; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5 --enc max1 --obits="
python3 spec128.py $K $O/f5o.s $F
python3 spec128.py $K $O/f5o-hw.s $F --hwid
python3 spec128.py $K $O/f5o-trap.s $F --trap
python3 spec128.py $K $O/f5o-neg.s $F --neg
python3 spec128.py $K $O/f5o-nr.s $F --noreset
(cd $O && sha256sum *.s > SHA256SUMS)
