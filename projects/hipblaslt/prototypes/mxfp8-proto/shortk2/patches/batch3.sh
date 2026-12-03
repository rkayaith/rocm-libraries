#!/bin/bash
# batch3.sh (host): validate (GPU 6) the xpos/policy and N=32 sweep kernels, then exploratory timing: xpos/policy sweep,
# N=32 order/pre/policy sweep, attribution diagnostics, FlyDSL wide sweep
cd "$(dirname "$0")/.."
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2
docker exec -w /workspace $C bash patches/vb.sh check6 v7 3 x0 x1 x2 x3 x4 x6 wsc1 | grep -v " True True "
docker exec -w /workspace $C bash patches/vn.sh check6 v8 lb3x o1 o2 o3 p2 p4 wsc1 awpre | grep -v " True True "
echo validated
declare -A XS=([1152]="x1 x3 x4 x6" [1792]="x1 x3 x4 x6" [4096]="x0 x2 x3" [5120]="x1 x3 x4" [8192]="x0 x2 x3")
for sh in 1_5120_1152 4_5120_1152 1_5120_1792 4_5120_1792 1_1280_4096 4_1280_4096 1_2048_5120 4_2048_5120 1_1280_8192 4_1280_8192; do
  IFS=_ read T H1 M <<< "$sh"
  python3 patches/tx.py x1-$sh $sh 1 3 3 ${XS[$M]} wsc1 | grep -E "PASS|DISCARD|FAILED"
  python3 patches/tx.py d1-$sh $sh 1 3 3 dg/m${M}_n${T}_E dg/m${M}_n${T}_W dg/m${M}_n${T}_M dg/m${M}_n${T}_L dg/m${M}_n${T}_A | grep -E "PASS|DISCARD|FAILED"
done
for sh in 32_1280_4096 32_1280_8192; do
  python3 patches/tx.py x1-$sh $sh 1 lb3x lb3x o1 o2 o3 p2 p4 wsc1 | grep -E "PASS|DISCARD|FAILED"
  python3 patches/tx.py d1-$sh $sh 1 lb3x lb3x dgE dgA dgB dgAB | grep -E "PASS|DISCARD|FAILED"
done
for sh in 1_5120_1152 4_5120_1152 1_5120_1792 4_5120_1792 1_1280_4096 4_1280_4096 1_2048_5120 4_2048_5120 1_1280_8192 4_1280_8192; do
  TX_FLYW=1 python3 patches/tx.py w1-$sh $sh 1 3 3 | grep -E "PASS|DISCARD|FAILED" | cut -c1-200
done
for sh in 32_1280_4096 32_1280_8192; do TX_FLYW=1 python3 patches/tx.py w1-$sh $sh 1 lb3x lb3x | grep -E "PASS|DISCARD|FAILED" | cut -c1-200; done
