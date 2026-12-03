#!/bin/bash
# build1792.sh NAME GEN64-OPTS... (inside the container): m1792n512 final c10-asr options + overrides -> kernels/e/NAME.s
cd /workspace; n=$1; shift
python3 patches/gen64.py kernels/src/l128-prod.s kernels/e/$n.s S=6 D=2 LRP=1 SC=pre STORE=stage TMAP=x74 INTER=LBW NTD=1 EPO=1 SAI=1 "$@" | cut -c1-150
python3 patches/hazscan.py scan kernels/e/$n.s | tail -1
