#!/bin/bash
# batch5.sh (host): validate activation-registers (xreg) variants, one exploratory run per decode shape
cd "$(dirname "$0")/.."
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2
docker exec -w /workspace $C bash patches/vb.sh check6 v11 3r 3gr | grep -v " True True "
echo validated
declare -A CX=([1152]="3 3r 3gr" [1792]="3 x5 x4 3r 3gr" [4096]="3 3r 3gr" [5120]="3 x1 3r 3gr" [8192]="3 3r 3gr")
for sh in 1_5120_1152 4_5120_1152 1_5120_1792 4_5120_1792 1_1280_4096 4_1280_4096 1_2048_5120 4_2048_5120 1_1280_8192 4_1280_8192; do
  IFS=_ read T H1 M <<< "$sh"
  python3 patches/tx.py xr1-$sh $sh 2 3 ${CX[$M]} | grep -E "PASS|DISCARD|FAILED" | sed -E "s/'f[sx][0-9]+': [0-9.]+, //g" | cut -c1-260
done
