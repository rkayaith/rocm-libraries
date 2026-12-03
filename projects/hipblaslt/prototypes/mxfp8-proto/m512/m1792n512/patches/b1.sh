#!/bin/bash
# b1.sh: first exploration batch (inside the container): ring depth S, weight lookahead D, order, tile map
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
for s in 3 4 5 6 7 8; do g s${s}d2 S=$s D=2; done
for d in 1 3 4; do g s6d$d S=6 D=$d; g s8d$d S=8 D=$d; done
g s6wlb S=6 D=2 ORDER=WLB
g s6lin S=6 D=2 TMAP=lin
g s6nt S=6 D=2 NTD=1
g s6epo S=6 D=2 EPO=1
