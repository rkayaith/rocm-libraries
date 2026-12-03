#!/bin/bash
# fly_abl.sh NAME...  (inside the container) FlyDSL variants by kernel name for M=25600 N=128 K=6144 (T=128):
# the DSv4.1 tuned CSV with only the T=128 row's kernelName replaced (round7/n2048 fly_abl.sh method).
# Captures on the dev GPU (HIP 1 = GPU 7); timing happens on GPU 4 via rt.py --fly.
cd /workspace; mkdir -p helpers results/cap results/logs
for n in "$@"; do
  f=helpers/t128-$n.csv
  sed -E "s/^(gfx950,256,128,25600,6144,32x32,flydsl,bmm,1,[^,]*,)flydsl_bmm_mxfp8_mfma_t128x128x128_w1x4_nb5_sk1_bd2_nt,/\1flydsl_bmm_mxfp8_mfma_$n,/" \
    /workspace/sources/aiter/aiter/configs/model_configs/dsv41_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv > $f
  grep -q "mfma_$n," $f || { echo "csv edit failed $n"; exit 1; }
  HIP_VISIBLE_DEVICES=1 ASMLAB_T=128 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_FLY_CSV=/workspace/$f timeout 900 bash asmlab/scripts/capture.sh results/cap/fly-$n flydsl -- --data probe > results/logs/capture-fly-$n.log 2>&1
  echo "$n rc=$? $(grep -o '"name": "[^"]*"' results/cap/fly-$n/caps/*/meta.json 2>/dev/null | head -1) $(grep -o '"grid": \[[0-9, ]*\]' results/cap/fly-$n/caps/*/meta.json | head -1) $(grep -o '"ok": [a-z]*' results/cap/fly-$n/info.json | head -1)"
done
