#!/bin/bash
# run.sh MODE OUT [rt.py args...]   (COV_SHAPE set by in.sh) MODE check|neg -> dev GPU 7 (HIP 1); time -> GPU 5 (HIP 0)
cd /workspace; mode=$1; out=$2; shift 2; mkdir -p results/logs
CAP=results/cap/hipbmm-$COV_SHAPE
case $mode in
  check) HIP_VISIBLE_DEVICES=1 python3 patches/rt.py check $CAP --out $out "$@" ;;
  neg)   HIP_VISIBLE_DEVICES=1 python3 patches/rt.py check $CAP --out $out --negative "$@" ;;
  time)  HIP_VISIBLE_DEVICES=0 python3 patches/rt.py time $CAP --out $out "$@" ;;
esac 2>&1 | grep -v -i "warn\|^\[aiter\]\|torchcodec\|vllm._version\|__version__\|isort\|^ *x = "
