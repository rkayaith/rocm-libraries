#!/bin/bash
# att.sh LABEL REGEX ITER RT-ARGS... : (inside container) rocprofv3 ATT of dispatch ITER of kernels matching REGEX on the timing
# GPU (HIP 0) during rt.py once (full X rotation, --no-real) -> results/att/LABEL/{timeline,summary,seg}.txt
cd /workspace; label=$1; re=$2; iter=$3; shift 3
export ASMLAB_T=128 ASMLAB_H1=5120 ASMLAB_H2=1792 HIP_VISIBLE_DEVICES=0 RT_XROT=1; source asmlab/scripts/env.sh >/dev/null 2>&1
out=/workspace/results/att/$label; rm -rf $out; mkdir -p $out
timeout -s KILL 600 rocprofv3 --att \
  --att-library-path /prototypes/round7/n2048/tools/rocprof-trace-decoder-manylinux-2.28-0.1.6-Linux/opt/rocm/lib \
  --att-shader-engine-mask 0xFFFFFFFF --att-buffer-size 0x40000000 --kernel-iteration-range "[$iter]" \
  --kernel-include-regex "$re" -d $out -o $label -- \
  python3 patches/rt.py once results/cap/hipbmm-128_5120_1792 --out $out/once.json --no-real --iters $((iter + 4)) "$@" > $out/run.log 2>&1
echo "rc=$?"
ui=$(find $out -type d -name 'ui_output*' | head -1); echo "ui: $ui"
python3 patches/att_timeline.py "$ui" > $out/timeline.txt
python3 patches/att_summary.py "$ui" > $out/summary.txt
python3 patches/att_seg.py "$ui" 25 > $out/seg.txt
grep -E "median phase|last wave end|shader clock" $out/timeline.txt; head -20 $out/summary.txt
