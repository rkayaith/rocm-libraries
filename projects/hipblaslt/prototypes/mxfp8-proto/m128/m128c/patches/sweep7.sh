#!/bin/bash
# m128c sweep 7: tail: add1 encoding, early D offsets, pipelined polls, output before resets
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw7; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5 --obits="
python3 spec128.py $K $O/po.s $F --enc max1
python3 spec128.py $K $O/a1.s $F --enc add1
python3 spec128.py $K $O/a1-inj.s $F --enc add1 --naninj
python3 spec128.py $K $O/ed.s $F --enc add1 --edoff
python3 spec128.py $K $O/of.s $F --enc add1 --edoff --outfirst
python3 spec128.py $K $O/pp.s $F --enc add1 --edoff --outfirst --pipe
python3 spec128.py $K $O/pp3.s $F --enc add1 --edoff --outfirst --pipe --psleep 3
python3 spec128.py $K $O/pp-nr.s $F --enc add1 --edoff --outfirst --pipe --noreset
(cd $O && sha256sum *.s > SHA256SUMS)
