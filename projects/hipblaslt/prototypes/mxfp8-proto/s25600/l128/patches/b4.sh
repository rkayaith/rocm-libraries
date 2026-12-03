#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="S=5 D=2 LRP=1 BL=row"
g dR $C DBG=noR
g dB $C DBG=noB
g dW $C DBG=noW
g dM $C DBG=noM
g dBR $C DBG=noBnoR
g dWB $C DBG=noWnoB
