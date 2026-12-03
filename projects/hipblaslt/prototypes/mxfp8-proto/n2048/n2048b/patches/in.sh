#!/bin/bash
# in.sh MODE OUT [rt.py args...]  (inside the container) MODE check|neg|dump -> dev GPU 7 (HIP 1); time|once -> GPU 6 (HIP 0)
cd /workspace; export ASMLAB_T=2048; source asmlab/scripts/env.sh > /dev/null 2>&1
mode=$1; out=$2; shift 2; mkdir -p results/logs
case $mode in
  check) HIP_VISIBLE_DEVICES=1 python3 p8/rt.py check --out $out "$@" ;;
  neg)   HIP_VISIBLE_DEVICES=1 python3 p8/rt.py check --out $out --negative --no-fly "$@" ;;
  dump)  HIP_VISIBLE_DEVICES=1 python3 p8/rt.py dump --out $out --no-fly "$@" ;;
  time)  HIP_VISIBLE_DEVICES=0 python3 p8/rt.py time --out $out "$@" ;;
  once)  HIP_VISIBLE_DEVICES=0 python3 p8/rt.py once --out $out "$@" ;;
esac 2>&1 | grep -a -v -i "warn\|^\[aiter\]\|torchcodec\|vllm._version\|__version__\|isort\|^ *x = \|^ *warnings"
