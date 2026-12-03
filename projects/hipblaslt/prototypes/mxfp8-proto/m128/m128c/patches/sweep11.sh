#!/bin/bash
# m128c sweep 11: partial stores during the last K tile MFMAs (filv)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw11; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5 --obits= --enc add1 --edoff --pipe --psleep 3"
python3 spec128.py $K $O/pq3.s $F
python3 spec128.py $K $O/il.s $F --filv
python3 spec128.py $K $O/il-trap.s $F --filv --trap
python3 spec128.py $K $O/il-nr.s $F --filv --noreset
python3 spec128.py $K $O/il4.s --plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq "A0,A1|P,B0,B1,B2,B3,A2,A3" --dred --dwide --fpoll --obits= --enc add1 --edoff --pipe --psleep 3 --filv
(cd $O && sha256sum *.s > SHA256SUMS)
