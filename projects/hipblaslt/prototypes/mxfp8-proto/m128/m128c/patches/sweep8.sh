#!/bin/bash
# m128c sweep 8: pipelined polls without outfirst; tail diagnostics on the final
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw8; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5 --obits= --enc add1 --edoff"
python3 spec128.py $K $O/ed.s $F
python3 spec128.py $K $O/pq.s $F --pipe
python3 spec128.py $K $O/pq3.s $F --pipe --psleep 3
python3 spec128.py $K $O/pq6.s $F --pipe --psleep 6
python3 spec128.py $K $O/dx-noepi.s $F --dx noepi
python3 spec128.py $K $O/dx-store.s $F --fdx storeonly
python3 spec128.py $K $O/dx-nowait.s $F --fdx nowait
python3 spec128.py $K $O/dx-nores.s $F --noreset
(cd $O && sha256sum *.s > SHA256SUMS)
