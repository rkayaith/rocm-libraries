#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# run.sh MODE OUT [rt.py args...]   (COV_SHAPE set by in.sh) MODE check|neg|dstress -> dev GPU 7 (HIP 1); time|once|ptime|stress -> GPU 6 (HIP 0)
set -o pipefail
cd /workspace; mode=$1; out=$2; shift 2; mkdir -p results/logs
CAP=results/cap/hipbmm-$COV_SHAPE
case $mode in
  dstress) HIP_VISIBLE_DEVICES=1 python3 patches/rt.py stress $CAP --out $out --no-real "$@" ;;
  check6) HIP_VISIBLE_DEVICES=0 python3 patches/rt.py check $CAP --out $out "$@" ;;   # unvalidated kernels: own timing GPU 6 only
  neg6)   HIP_VISIBLE_DEVICES=0 python3 patches/rt.py check $CAP --out $out --negative "$@" ;;
  check) HIP_VISIBLE_DEVICES=1 python3 patches/rt.py check $CAP --out $out "$@" ;;
  neg)   HIP_VISIBLE_DEVICES=1 python3 patches/rt.py check $CAP --out $out --negative "$@" ;;
  time)  HIP_VISIBLE_DEVICES=0 python3 patches/rt.py time $CAP --out $out "$@" ;;
  once|ptime|tstamp|dump|stress)  HIP_VISIBLE_DEVICES=0 python3 patches/rt.py $mode $CAP --out $out "$@" ;;
esac 2>&1 | grep -v -i "warn\|^\[aiter\]\|torchcodec\|vllm._version\|__version__\|isort\|^ *x = "
