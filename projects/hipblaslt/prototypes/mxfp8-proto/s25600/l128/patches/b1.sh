#!/bin/bash
# b1.sh: first exploration batch (inside the container)
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
g f0 S=5 D=2 LRP=0
g f0fine S=5 D=2 LRP=0 LGKM=fine
g f0dir S=5 D=2 LRP=0 STORE=direct
g l52 S=5 D=2 LRP=1
g l42 S=4 D=2 LRP=1
g l62 S=6 D=2 LRP=1
g l72 S=7 D=2 LRP=1
g l63 S=6 D=3 LRP=1
g l73 S=7 D=3 LRP=1
g l53 S=5 D=3 LRP=1
