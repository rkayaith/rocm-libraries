#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="S=5 D=2 LRP=1 BL=row"
g c_s1 $C WCP=nt_sc1
g c_s0 $C WCP=nt_sc0
g c_s01 $C WCP=nt_sc0_sc1
g c_sc1 $C WCP=sc1
g c_sc0 $C WCP=sc0
