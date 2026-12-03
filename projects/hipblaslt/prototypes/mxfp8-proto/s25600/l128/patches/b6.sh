#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="S=5 D=2 LRP=1 BL=row"
g dMR $C DBG=noMnoR
g dMB $C DBG=noMnoB
g dMRB $C DBG=noMnoRnoB
g dMRBd6 S=5 D=6 LRP=1 BL=row DBG=noMnoRnoB
g dMRBnn $C DBG=noMnoRnoB WNT=0
