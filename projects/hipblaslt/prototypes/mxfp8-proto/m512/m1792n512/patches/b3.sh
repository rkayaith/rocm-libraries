#!/bin/bash
# b3.sh: tile maps (weight tiles x token tiles per XCD), with nt weight loads (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="NTD=1 EPO=1 WNT=1"
g m74 S=8 D=2 TMAP=x74 $o
g m142 S=8 D=2 TMAP=x142 $o
g m281 S=8 D=2 TMAP=x281 $o
g m35 S=8 D=2 TMAP=xcd $o
g m74d3 S=8 D=3 TMAP=x74 $o
g m74s7 S=7 D=2 TMAP=x74 $o
g m74s6 S=6 D=2 TMAP=x74 $o
g m74w S=8 D=2 TMAP=x74 NTD=1 EPO=1
