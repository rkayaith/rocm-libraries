#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# att.sh LABEL ITER RT-ARGS...  (inside the container) thread trace (rocprofv3 ATT, decoder 0.1.6 from round7/n2048/tools)
# on GPU 4 (HIP 0): rt.py once (72 rotating slots, eager), traced dispatch ITER of the kernels matching ATT_RE
# (default 'Cijk_|mxscale'; dispatch 0 = the production golden call). -> results/att/LABEL/{timeline,summary,seg}.txt
cd /workspace; label=$1; iter=$2; shift 2
out=/workspace/results/att/$label; rm -rf $out; mkdir -p $out
HIP_VISIBLE_DEVICES=0 timeout -s KILL 300 rocprofv3 --att \
  --att-library-path /prototypes/round7/n2048/tools/rocprof-trace-decoder-manylinux-2.28-0.1.6-Linux/opt/rocm/lib \
  --att-shader-engine-mask 0xFFFFFFFF --att-buffer-size 0x40000000 --kernel-iteration-range "[$iter]" \
  --kernel-include-regex "${ATT_RE:-Cijk_|mxscale}" -d $out -o $label -- \
  python3 patches/rt.py once results/cap/hipbmm --out $out/rt.json --iters $((iter + 2)) "$@" > $out/run.log 2>&1
echo "rc=$?"
ui=$(find $out -type d -name 'ui_output*' | head -1); echo "ui: $ui"
python3 patches/att_timeline.py "$ui" > $out/timeline.txt
python3 patches/att_summary.py "$ui" > $out/summary.txt
python3 patches/att_seg.py "$ui" 25 > $out/seg.txt
grep -E "median phase|last wave end|shader clock" $out/timeline.txt; head -1 $out/seg.txt; head -16 $out/summary.txt
