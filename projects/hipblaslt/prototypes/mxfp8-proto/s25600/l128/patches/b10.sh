#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="S=5 D=2 LRP=1 BL=row"
g b_sc0 $C BCP=sc0
g b_nt $C BCP=nt
g b_sc1 $C BCP=sc1
g o_nt $C NTD=1
g sct $C SC=tile
g p_wbp $C PRO=WBP
