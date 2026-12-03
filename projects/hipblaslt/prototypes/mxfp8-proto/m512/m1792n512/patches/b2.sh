#!/bin/bash
# b2.sh: S8 combinations, tile maps, prologue order (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
g s8d2 S=8 D=2
g s8d3 S=8 D=3
g s8d2n S=8 D=2 NTD=1
g s8d2ne S=8 D=2 NTD=1 EPO=1
g s8d3ne S=8 D=3 NTD=1 EPO=1
g s8wlb S=8 D=2 ORDER=WLB NTD=1 EPO=1
g s8lwb S=8 D=2 ORDER=LWB NTD=1 EPO=1
g s8x74 S=8 D=2 TMAP=x74 NTD=1 EPO=1
g s8pwb S=8 D=2 PRO=PWB NTD=1 EPO=1
g s8wbp S=8 D=2 PRO=WBP NTD=1 EPO=1
g s8wnt S=8 D=2 WNT=1 NTD=1 EPO=1
