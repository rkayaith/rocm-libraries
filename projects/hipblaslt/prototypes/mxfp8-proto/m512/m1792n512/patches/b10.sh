#!/bin/bash
# b10.sh: barrier after the first MFMAs of the tile (inside the container); base j6 = S6 D2 x74 NTD EPO SAI INTER=LBW
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="S=6 D=2 TMAP=x74 NTD=1 EPO=1 SAI=1 INTER=LBW"
g j6 $o
g bp1 $o BARPOS=1
g bp2 $o BARPOS=2
g bp4 $o BARPOS=4
g bp2s8 S=8 D=2 TMAP=x74 NTD=1 EPO=1 SAI=1 INTER=LBW BARPOS=2
g bp2d3 S=6 D=3 TMAP=x74 NTD=1 EPO=1 SAI=1 INTER=LBW BARPOS=2
