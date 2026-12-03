#!/bin/bash
# batch4.sh (host): validate new candidates on GPU 6; FlyDSL refinement runs; candidate exploration (1 run each)
cd "$(dirname "$0")/.."
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2
docker exec -w /workspace $C bash patches/vb.sh check6 v9 3g x5 x6s x4s x1s x2s x3s x6g x4g x2sg x1sg x1g lcp | grep -v " True True "
docker exec -w /workspace $C bash patches/vn.sh check6 v10 p2c p2d o4 p1 | grep -v " True True "
echo validated
for sh in 1_5120_1152 4_5120_1152 1_5120_1792 4_5120_1792 1_1280_4096 4_1280_4096 1_2048_5120 4_2048_5120 1_1280_8192 4_1280_8192; do
  TX_FLYR=1 python3 patches/tx.py r1-$sh $sh 1 3 3 3g | grep -E "PASS|DISCARD|FAILED" | cut -c1-300
done
for sh in 32_1280_4096 32_1280_8192; do TX_FLYR=1 python3 patches/tx.py r1-$sh $sh 1 lb3x lb3x p2 o2 | grep -E "PASS|DISCARD|FAILED" | cut -c1-300; done
declare -A CX=([1152]="3 3g x3 x3s" [1792]="3 3g x4 x5 x6 x6s x4s x6g x4g" [4096]="3 3g wsc1" [5120]="3 3g x1 x1s x1g" [8192]="3 3g x2 wsc1 x2s x2sg x1sg")
for r in 1 2; do
for sh in 1_5120_1152 4_5120_1152 1_5120_1792 4_5120_1792 1_1280_4096 4_1280_4096 1_2048_5120 4_2048_5120 1_1280_8192 4_1280_8192; do
  IFS=_ read T H1 M <<< "$sh"
  python3 patches/tx.py c$r-$sh $sh $r 3 ${CX[$M]} | grep -E "PASS|DISCARD|FAILED" | cut -c1-400
done
for sh in 32_1280_4096 32_1280_8192; do python3 patches/tx.py c$r-$sh $sh $r lb3x lb3x p2 o2 p2c p2d o4 p1 | grep -E "PASS|DISCARD|FAILED" | cut -c1-400; done
done
