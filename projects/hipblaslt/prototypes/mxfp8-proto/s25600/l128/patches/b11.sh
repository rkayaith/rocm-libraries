#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="LRP=1 BL=row STORE=stage"
g f_sct S=5 D=2 $C SC=tile
g f_sctd3 S=5 D=3 $C SC=tile
g f_wbp S=5 D=2 $C PRO=WBP
g f_s7 S=7 D=2 $C
g f_sct7 S=7 D=2 $C SC=tile
g f_sct3 S=3 D=2 $C SC=tile
