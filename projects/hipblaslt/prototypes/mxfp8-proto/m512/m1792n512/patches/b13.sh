#!/bin/bash
# b13.sh: leave-one-out from the final kernel c10-asr (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
g lo-pla  S=2 D=1 LRP=1 SC=pre STORE=stage TMAP=x74 INTER=LBW NTD=1 EPO=1 SAI=1
g lo-xcd  S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=lin INTER=LBW NTD=1 EPO=1 SAI=1
g lo-lrp  S=6 D=2 LRP=0 SC=pre STORE=stage TMAP=x74 ORDER=LBW INTER=BW NTD=1 EPO=1 SAI=1
g lo-sp   S=6 D=2 LRP=1 SC=tile STORE=stage TMAP=x74 INTER=LBW NTD=1 EPO=1 SAI=1
g lo-wl   S=6 D=2 LRP=1 SC=pre STORE=direct TMAP=x74 INTER=LBW NTD=1 EPO=1 SAI=1
g lo-ls   S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 ORDER=WLB NTD=1 EPO=1 SAI=1
g lo-nt   S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 INTER=LBW EPO=1 SAI=1
g lo-et   S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 INTER=LBW NTD=1 SAI=1
