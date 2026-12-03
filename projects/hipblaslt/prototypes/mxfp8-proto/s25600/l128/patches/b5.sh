#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="LRP=1 BL=row"
g d4 S=5 D=4 $C
g d5 S=5 D=5 $C
g d6 S=5 D=6 $C
g d4s7 S=7 D=4 $C
g d6s7 S=7 D=6 $C
g d6s3 S=3 D=6 $C
g d4nt S=5 D=4 $C WNT=0
g d6dW S=5 D=6 $C DBG=noB
