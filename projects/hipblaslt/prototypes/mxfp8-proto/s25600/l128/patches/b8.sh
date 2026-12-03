#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
g l52r S=5 D=2 LRP=1 BL=row
g r64 S=5 D=2 LRP=1 BL=row RW=64
g r64f S=5 D=2 LRP=0 BL=row RW=64
g r64s4 S=4 D=2 LRP=1 BL=row RW=64
g r64d3 S=4 D=3 LRP=1 BL=row RW=64
