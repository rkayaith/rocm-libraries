#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# in.sh SHAPE MODE OUT [dp.py args...] : inside the container (GPU 4 = HIP 0), asmlab environment for SHAPE=T_H1_H2
# (PyTorch T, H1, H2; hipBLASLt M=H2 N=T K=H1). Production capture: results/cap/SHAPE.
set -o pipefail
cd /workspace
sh=$1; mode=$2; out=$3; shift 3
IFS=_ read T H1 H2 <<< "$sh"
export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
source asmlab/scripts/env.sh > /dev/null 2>&1
HIP_VISIBLE_DEVICES=${DP_DEV:-0} python3 patches/dp.py $mode results/cap/$sh --out $out "$@" 2>&1 \
  | grep -a -v -i "warn\|^\[aiter\]\|torchcodec\|vllm._version\|__version__\|isort\|^ *x = "
