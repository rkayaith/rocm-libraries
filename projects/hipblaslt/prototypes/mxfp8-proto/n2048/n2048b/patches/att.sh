#!/bin/bash
# att.sh LABEL ITER RT-ARGS...  (inside the container) rocprofv3 ATT (decoder 0.1.6) on GPU 6 (HIP 0), rt.py once
# (72 rotating slots, eager), traced dispatch ITER of the kernels matching ATT_RE (default Cijk_ for chain kernels;
# use ATT_RE=mxscale for FlyDSL). -> results/att/LABEL/{timeline.txt,summary.txt}
cd /workspace; export ASMLAB_T=2048; source asmlab/scripts/env.sh > /dev/null 2>&1
label=$1; iter=$2; shift 2
out=/workspace/results/att/$label; rm -rf $out; mkdir -p $out
HIP_VISIBLE_DEVICES=0 timeout -s KILL 400 rocprofv3 --att \
  --att-library-path /workspace/tools/rocprof-trace-decoder-manylinux-2.28-0.1.6-Linux/opt/rocm/lib \
  --att-shader-engine-mask 0xFFFFFFFF --att-buffer-size 0x40000000 --kernel-iteration-range "[$iter]" \
  --kernel-include-regex "${ATT_RE:-Cijk_}" -d $out -o $label -- \
  python3 p8/rt.py once --out $out/rt.json --iters $((iter + 3)) "$@" > $out/run.log 2>&1
echo "rc=$?"
ui=$(find $out -type d -name 'ui_output*' | head -1); echo "ui: $ui"
python3 scripts/att_timeline.py "$ui" > $out/timeline.txt
python3 scripts/att_summary.py "$ui" > $out/summary.txt
grep -E "median phase|last wave end|shader clock" $out/timeline.txt; head -20 $out/summary.txt
