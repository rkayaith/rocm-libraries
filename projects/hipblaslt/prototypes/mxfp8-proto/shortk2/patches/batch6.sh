#!/bin/bash
cd "$(dirname "$0")/.."
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2
MS="1152 1792" NS=4 docker exec -e MS="1152 1792" -e NS=4 -w /workspace $C bash patches/vb.sh check6 v12 x1r x4r x6r 3rlcp 3rlr | grep -v " True True "
echo validated
for sh in 4_5120_1152 4_5120_1792; do python3 patches/tx.py xr2-$sh $sh 3 3r 3r x1r x4r x6r 3 | grep -E "PASS|DISCARD|FAILED" | sed -E "s/'f[sx][0-9]+': [0-9.]+, //g; s/gate.*//"; done
