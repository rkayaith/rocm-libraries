#!/bin/bash
# b9.sh: ring depth with the iLBW spread (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="TMAP=x74 NTD=1 EPO=1 SAI=1 INTER=LBW"
for s in 3 4 5 6 7; do g j$s S=$s D=2 $o; done
g j6d3 S=6 D=3 $o
g j6l1 S=6 D=2 $o LSTART=1
g j5d3 S=5 D=3 $o
