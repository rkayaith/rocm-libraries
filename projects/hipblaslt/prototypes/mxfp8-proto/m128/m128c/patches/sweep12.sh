#!/bin/bash
# m128c sweep 12: alpha in the prologue; load diagnostics on the final
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw12; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --enc add1 --splits 5 --obits= --edoff --pipe --psleep 3"
python3 spec128.py $K $O/pq.s $F
python3 spec128.py $K $O/ea.s $F --ealpha
python3 spec128.py $K $O/dx-noa.s $F --dx noa
python3 spec128.py $K $O/dx-nob.s $F --dx nob
python3 spec128.py $K $O/dx-noepi.s $F --dx noepi
(cd $O && sha256sum *.s > SHA256SUMS)
