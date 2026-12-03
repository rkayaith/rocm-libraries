#!/bin/bash
# m128c sweep 4: 5-split fpoll: cache bits of partial stores / reloads / resets / output, reset cost (diag)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw4; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5"
python3 spec128.py $K $O/f5.s $F
python3 spec128.py $K $O/pnt.s $F --pbits nt
python3 spec128.py $K $O/r1.s $F --rbits sc1
python3 spec128.py $K $O/rnt.s $F --rbits "nt sc0 sc1"
python3 spec128.py $K $O/znt.s $F --zbits nt
python3 spec128.py $K $O/z1.s $F --zbits sc1
python3 spec128.py $K $O/o0.s $F --obits ""
python3 spec128.py $K $O/nr.s $F --noreset
(cd $O && sha256sum *.s > SHA256SUMS)
