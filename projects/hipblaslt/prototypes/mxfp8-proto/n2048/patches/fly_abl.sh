#!/bin/bash
# FlyDSL ablation captures at T=2048: fly_abl.sh NAME... (NAME = FlyDSL config without the flydsl_bmm_mxfp8_mfma_ prefix)
# Captures run on the dev GPU (HIP0 = physical GPU 7 on the MI350X host); timing happens separately on GPU 6.
cd /workspace; mkdir -p helpers/fly results/cap results/logs
for n in "$@"; do
  sk=$(echo $n | sed -E 's/.*_sk([0-9]+).*/\1/')
  f=helpers/fly/n2048-$n.csv
  # full AITER DSv4.1 table (as round5/t512 did) with only the T=2048 row replaced
  sed -E "s/^gfx950,256,2048,1152,5120,32x32,flydsl,bmm,[0-9]+,([^,]*),flydsl_bmm_mxfp8_mfma_t96x128x256_w1x4_nb3_sk1_bd2_xcd,/gfx950,256,2048,1152,5120,32x32,flydsl,bmm,$sk,\1,flydsl_bmm_mxfp8_mfma_$n,/" /workspace/sources/aiter/aiter/configs/model_configs/dsv41_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv > $f
  grep -q "mfma_$n," $f || { echo "csv edit failed"; exit 1; }
  rm -rf results/cap/fly-$n
  HIP_VISIBLE_DEVICES=${CAPDEV:-1} ASMLAB_T=2048 ASMLAB_FLY_CSV=/workspace/$f ASMLAB_RE='mxscale|flydsl' timeout 900 bash asmlab/scripts/capture.sh results/cap/fly-$n flydsl -- --data probe > results/logs/capture-fly-$n.log 2>&1
  echo "$n rc=$? $(grep -o '"name": "[^"]*"' results/cap/fly-$n/caps/*/meta.json 2>/dev/null | head -1) $(grep -o '"grid": \[[0-9, ]*\]' results/cap/fly-$n/caps/*/meta.json | head -1)"
done
