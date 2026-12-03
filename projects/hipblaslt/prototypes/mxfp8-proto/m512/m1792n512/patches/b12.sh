#!/bin/bash
# b12.sh: diagnostics for the idle-CU question (inside the container): fewer K tiles (wrong output), 256-workgroup grid with duplicates
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="S=6 D=2 TMAP=x74 INTER=LBW NTD=1 EPO=1 SAI=1"
g d20 $o
g d18 $o NTK=18
g d17 $o NTK=17
g u20 $o DUP=1
g u18 $o DUP=1 NTK=18
