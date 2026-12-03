#!/bin/bash
# m128c sweep 9: partial / reset store cache policy on pq3 (write-back cost at kernel end)
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw9; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5 --obits= --enc add1 --edoff --pipe --psleep 3"
python3 spec128.py $K $O/pq3.s $F
python3 spec128.py $K $O/p1.s $F --pbits sc1
python3 spec128.py $K $O/p1z1.s $F --pbits sc1 --zbits sc1
python3 spec128.py $K $O/p1znt.s $F --pbits sc1 --zbits nt
python3 spec128.py $K $O/pnt.s $F --pbits nt
python3 spec128.py $K $O/dx-store1.s $F --pbits sc1 --fdx storeonly
python3 spec128.py $K $O/dx-store.s $F --fdx storeonly
python3 spec128.py $K $O/dx-noepi.s $F --dx noepi
(cd $O && sha256sum *.s > SHA256SUMS)
