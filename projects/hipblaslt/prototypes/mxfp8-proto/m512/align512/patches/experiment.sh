#!/usr/bin/env bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# Host-side driver. Every timing row shares X and the same 72 W/SW slots.
set -euo pipefail
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/align512
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-align512
v=(--v route-before=p:kernels/r6-sps.s:198:0x80006 --v route-after=p:kernels/r6-asr.s:198:0x80006 --v n512c-before=p:kernels/c5-nt.s:198:0x80006 --v n512c-after=p:kernels/c6-asr.s:198:0x80006)
f=(--flyk fly-nb9=t48x64x256_w1x4_nb9_sk1_bd2_xcd --flyk fly-nb12=t48x64x256_w1x4_nb12_sk1_bd2_xcd)
docker exec "$C" bash patches/in.sh check results/check.json "${v[@]}" "${f[@]}" > "$R/results/check.log" 2>&1
docker exec "$C" bash patches/in.sh neg results/negative.json "${v[@]}" "${f[@]}" > "$R/results/negative.log" 2>&1
for i in 1 2 3 4; do
  if ((i % 2)); then rows=("${v[@]}"); else rows=(--v n512c-after=p:kernels/c6-asr.s:198:0x80006 --v n512c-before=p:kernels/c5-nt.s:198:0x80006 --v route-after=p:kernels/r6-asr.s:198:0x80006 --v route-before=p:kernels/r6-sps.s:198:0x80006); fi
  bash "$R/patches/timed.sh" paired$i "${rows[@]}" "${f[@]}" > "$R/results/paired$i.log" 2>&1
  tail -4 "$R/results/paired$i.log"
done
docker exec "$C" python3 patches/summarize.py results > "$R/results/paired-summary.txt"
for row in route-before:r6-sps route-after:r6-asr n512c-before:c5-nt n512c-after:c6-asr; do
  label=${row%:*}; kernel=${row#*:}
  bash "$R/patches/gated.sh" pmc-$label "PMC_ONLY='SQ_LDS_UNALIGNED_STALL SQ_INSTS_LDS SQ_WAVES' bash patches/pmc.sh $label --no-real --v $label=p:kernels/$kernel.s:198:0x80006" > "$R/results/pmc-$label.log" 2>&1
  tail -6 "$R/results/pmc-$label.log"
done
for row in before:c5-nt after:c6-asr; do
  label=${row%:*}; kernel=${row#*:}
  bash "$R/patches/gated.sh" att-$label "bash patches/att.sh $label 6 --no-real --v $label=p:kernels/$kernel.s:198:0x80006" > "$R/results/att-$label.log" 2>&1
  tail -5 "$R/results/att-$label.log"
done
