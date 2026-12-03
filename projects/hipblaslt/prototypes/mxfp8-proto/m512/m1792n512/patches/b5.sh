#!/bin/bash
# b5.sh: W(1) placement in the fill, per-iteration order (inside the container); base a1 = S8 D2 x74 NTD EPO SAI
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="S=8 D=2 TMAP=x74 NTD=1 EPO=1 SAI=1"
g a1 $o
g w1b0 $o W1AT=0
g w1b1 $o W1AT=1
g w1b3 $o W1AT=3
g o_wbl $o ORDER=WBL
g o_wlb $o ORDER=WLB
g o_blw $o ORDER=BLW
g a1d3 S=8 D=3 TMAP=x74 NTD=1 EPO=1 SAI=1
g r10 S=10 D=2 TMAP=x74 NTD=1 EPO=1 SAI=1 SREG=1 PANOV=1 F=8
