#!/bin/bash
# run.sh MODE OUT [rt.py args...]   MODE check|neg -> dev GPU 7 (HIP 1); time|once -> GPU 4 (HIP 0) after idle record
# Chain B base specs: $R4 $R5 $R6 (label=layout:code:grid:wgmword).
cd /workspace; mode=$1; out=$2; shift 2; mkdir -p results/logs
case $mode in
  dstress) HIP_VISIBLE_DEVICES=${CHKDEV:-0} python3 patches/rt.py stress ${RT_CAP:-results/cap/hipbmm} --out $out --no-real "$@" ;;
  check) HIP_VISIBLE_DEVICES=${CHKDEV:-0} python3 patches/rt.py check ${RT_CAP:-results/cap/hipbmm} --out $out "$@" ;;
  neg)   HIP_VISIBLE_DEVICES=${CHKDEV:-0} python3 patches/rt.py check ${RT_CAP:-results/cap/hipbmm} --out $out --negative --no-real "$@" ;;
  time)  HIP_VISIBLE_DEVICES=0 python3 patches/rt.py time ${RT_CAP:-results/cap/hipbmm} --out $out "$@" ;;
  once|ptime|tstamp|dump|stress|xstamp|sstress)  HIP_VISIBLE_DEVICES=0 python3 patches/rt.py $mode ${RT_CAP:-results/cap/hipbmm} --out $out "$@" ;;
esac 2>&1 | grep -v -i "warn\|^\[aiter\]\|torchcodec\|vllm._version\|__version__\|isort\|^ *x = "
