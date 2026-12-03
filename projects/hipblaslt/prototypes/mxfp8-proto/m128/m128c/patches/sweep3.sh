#!/bin/bash
# m128c sweep 3: fpoll variants (wide/narrow output, 5 splits), no-reset negative control
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw3; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3"
python3 spec128.py $K $O/wd.s $F --pksum --ownreg --wide
python3 spec128.py $K $O/fp.s $F --dred --dwide --fpoll
python3 spec128.py $K $O/fpn.s $F --dred --fpoll
python3 spec128.py $K $O/f5.s $F --dred --dwide --fpoll --splits 5
python3 spec128.py $K $O/f5-trap.s $F --dred --dwide --fpoll --splits 5 --trap
python3 spec128.py $K $O/fp-nr.s $F --dred --dwide --fpoll --noreset
(cd $O && sha256sum *.s > SHA256SUMS)
