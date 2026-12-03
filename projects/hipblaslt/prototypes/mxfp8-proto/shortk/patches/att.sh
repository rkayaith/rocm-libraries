#!/bin/bash
# att.sh LABEL SHAPE REGEX ITER [rt.py args...] : (inside the container) rocprofv3 ATT of dispatch ITER of the kernels
# matching REGEX on GPU 6 (HIP 0), rt.py once mode under full rotation (RT_XROT=1). -> results/att/LABEL/{timeline,summary,seg}.txt
cd /workspace; label=$1; sh=$2; re=$3; iter=$4; shift 4
IFS=_ read T H1 H2 <<< "$sh"
export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 COV_SHAPE=$sh RT_XROT=1 HIP_VISIBLE_DEVICES=0
source asmlab/scripts/env.sh >/dev/null 2>&1
out=/workspace/results/att/$label; rm -rf $out; mkdir -p $out
timeout -s KILL 600 rocprofv3 --att \
  --att-library-path /prototypes/round7/n2048/tools/rocprof-trace-decoder-manylinux-2.28-0.1.6-Linux/opt/rocm/lib \
  --att-shader-engine-mask 0xFFFFFFFF --att-buffer-size 0x40000000 --kernel-iteration-range "[$iter]" \
  --kernel-include-regex "$re" -d $out -o $label -- \
  python3 patches/rt.py once results/cap/hipbmm-$sh --out $out/once.json --iters $((iter + 4)) "$@" > $out/run.log 2>&1
echo "rc=$?"
ui=$(find $out -type d -name 'ui_output*' | head -1); echo "ui: $ui"
python3 patches/att_timeline.py "$ui" > $out/timeline.txt
python3 patches/att_summary.py "$ui" > $out/summary.txt
python3 patches/att_seg.py "$ui" 25 > $out/seg.txt
grep -E "median phase|last wave end|shader clock" $out/timeline.txt; head -30 $out/summary.txt
rm -rf $(find $out -maxdepth 3 -name '*.att' -o -maxdepth 3 -name '*.out' 2>/dev/null) 2>/dev/null; true
