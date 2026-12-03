#!/bin/bash
# b11.sh: chain candidates (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
g q1 S=2 D=1 LRP=0 SC=tile STORE=direct TMAP=lin ORDER=WLB
g q2 S=6 D=2 LRP=0 SC=tile STORE=direct TMAP=lin ORDER=WLB
g q3 S=6 D=2 LRP=0 SC=tile STORE=direct TMAP=x74 ORDER=WLB
g q4 S=6 D=2 LRP=1 SC=tile STORE=direct TMAP=x74 ORDER=WLB
g q5 S=6 D=2 LRP=1 SC=pre STORE=direct TMAP=x74 ORDER=WLB
g q6 S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 ORDER=WLB
g q7 S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 ORDER=WLB INTER=LBW
g q8 S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 ORDER=WLB INTER=LBW NTD=1
g q9 S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 ORDER=WLB INTER=LBW NTD=1 EPO=1
g q10 S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 ORDER=WLB INTER=LBW NTD=1 EPO=1 SAI=1
g q1n S=2 D=1 LRP=0 SC=tile STORE=direct TMAP=lin ORDER=WLB NEG=1
g q4s S=6 D=2 LRP=0 SC=pre STORE=direct TMAP=x74 ORDER=WLB SAI=1
