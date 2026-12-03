#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# Called inside the ntstores container: case.sh SHAPE check|time TAG
set -euo pipefail
cd /workspace
shape=$1; mode=$2; tag=$3
export ASMLAB_LIB=/opt/rocm
if [[ $mode == check ]]; then export HIP_VISIBLE_DEVICES=1; else export HIP_VISIBLE_DEVICES=0; fi
case $shape in
  m32-1152|m32-1792|m128)
    source asmlab/scripts/env.sh
    python3 patches/paired.py results/$shape-$mode-manifest.json --mode "$mode" --telemetry --out results/$tag.json ;;
  n2048)
    export ASMLAB_T=2048 ASMLAB_H1=5120 ASMLAB_H2=1152
    source asmlab/scripts/env.sh
    python3 patches/rt.py "$mode" --out results/$tag.json --bus e8 \
      --v final=p:/workspace/results/cap/n2048:/workspace/kernels/n2048-final.s \
      --v d-alt=p:/workspace/results/cap/n2048:/workspace/kernels/n2048-d-alt.s
    if [[ $mode == check ]]; then
      python3 patches/rt.py check --negative --no-fly --out results/$tag-neg.json \
        --v final=p:/workspace/results/cap/n2048:/workspace/kernels/n2048-final.s \
        --v d-alt=p:/workspace/results/cap/n2048:/workspace/kernels/n2048-d-alt.s
    fi ;;
  s25600)
    export ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_WROWS=32
    source asmlab/scripts/env.sh
    specs=(final=/workspace/results/cap/s25600:/workspace/kernels/s25600-final.s@pc d-alt=/workspace/results/cap/s25600:/workspace/kernels/s25600-d-alt.s@pc flydsl=/workspace/results/cap/fly-s25600@shw)
    python3 patches/pair.py "$mode" "${specs[@]}" --out results/$tag.json
    if [[ $mode == check ]]; then python3 patches/pair.py check --negative "${specs[@]}" --out results/$tag-neg.json; fi ;;
esac
