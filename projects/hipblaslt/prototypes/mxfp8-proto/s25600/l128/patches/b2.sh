#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
g f0r S=5 D=2 LRP=0 BL=row
g l52r S=5 D=2 LRP=1 BL=row
g l72r S=7 D=2 LRP=1 BL=row
g l63r S=6 D=3 LRP=1 BL=row
g f7r S=7 D=2 LRP=0 BL=row
