#!/bin/bash
# m128c sweep 10: BF16 partials (experiment, different numerics)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw10; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5 --obits= --enc add1 --edoff --pipe --psleep 3"
python3 spec128.py $K $O/pq3.s $F
python3 spec128.py $K $O/bf.s $F --bfp
python3 spec128.py $K $O/bf-inj.s $F --bfp --naninj
python3 spec128.py $K $O/bf-nr.s $F --bfp --noreset
(cd $O && sha256sum *.s > SHA256SUMS)
