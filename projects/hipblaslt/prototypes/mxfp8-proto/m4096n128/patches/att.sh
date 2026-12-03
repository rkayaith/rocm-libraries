#!/bin/bash
# att.sh LABEL MANIFEST SELECT REGEX ITER : (inside container) rocprofv3 ATT of dispatch ITER of kernels matching REGEX
# on GPU 6 (HIP 0), paired.py once mode with 72 rotating weight slots. -> results/att/LABEL/{timeline,summary,seg}.txt
cd /workspace; label=$1; man=$2; sel=$3; re=$4; iter=$5
export HIP_VISIBLE_DEVICES=0 ASMLAB_LIB=/opt/rocm; source asmlab/scripts/env.sh >/dev/null 2>&1
out=/workspace/results/att/$label; rm -rf $out; mkdir -p $out
cd patches
timeout -s KILL 400 rocprofv3 --att \
  --att-library-path /prototypes/round7/n2048/tools/rocprof-trace-decoder-manylinux-2.28-0.1.6-Linux/opt/rocm/lib \
  --att-shader-engine-mask 0xFFFFFFFF --att-buffer-size 0x40000000 --kernel-iteration-range "[$iter]" \
  --kernel-include-regex "$re" -d $out -o $label -- \
  python3 paired.py $man --mode once --select $sel --iters $((iter + 4)) --out $out/once.json > $out/run.log 2>&1
echo "rc=$?"
ui=$(find $out -type d -name 'ui_output*' | head -1); echo "ui: $ui"
python3 att_timeline.py "$ui" > $out/timeline.txt
python3 att_summary.py "$ui" > $out/summary.txt
python3 att_seg.py "$ui" 25 > $out/seg.txt
grep -E "median phase|last wave end|shader clock" $out/timeline.txt; head -20 $out/summary.txt
