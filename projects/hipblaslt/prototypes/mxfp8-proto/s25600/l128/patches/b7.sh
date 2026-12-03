#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="S=5 D=2 LRP=1 BL=row"
g dMRBp $C DBG=noMnoRnoB WPAIR=1
g dMRBx2 $C DBG=noMnoRnoB TMAP=x2
g dMRBx8 $C DBG=noMnoRnoB TMAP=x8
g dMRBp4 S=5 D=4 LRP=1 BL=row DBG=noMnoRnoB WPAIR=1
g wp $C WPAIR=1
g x8 $C TMAP=x8
g x2 $C TMAP=x2
