#!/bin/bash
# att8.sh LABEL REGEX ITER SPEC... : thread trace (rocprofv3 ATT, decoder 0.1.6) of dispatch ITER of the kernels
# matching REGEX, eager launches from pair.py once (same shared inputs as the timing runs), timing GPU.
# -> results/att/LABEL/{timeline.txt,summary.txt,when.txt}
set -u
cd /workspace; source asmlab/scripts/env.sh
export ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_LIB=/opt/rocm ASMLAB_WROWS=32
label=$1 re=$2 iter=$3; shift 3
out=/workspace/results/att/$label; rm -rf $out; mkdir -p $out
HIP_VISIBLE_DEVICES=0 timeout -s KILL 600 rocprofv3 --att \
  --att-library-path /workspace/tools/rocprof-trace-decoder-manylinux-2.28-0.1.6-Linux/opt/rocm/lib \
  --att-shader-engine-mask 0xFFFFFFFF --att-buffer-size 0x40000000 --kernel-iteration-range "[$iter]" \
  --kernel-include-regex "$re" -d $out -o $label -- \
  python3 patches/pair.py once "$@" --iters $((iter + 2)) --out $out/once.json > $out/run.log 2>&1
echo "rc=$?"
ui=$(find $out -type d -name 'ui_output*' | head -1); echo "ui: $ui"
python3 scripts/att_timeline.py "$ui" > $out/timeline.txt
python3 scripts/att_summary.py "$ui" > $out/summary.txt
python3 scripts/att_when.py "$ui" > $out/when.txt
grep -E "median phase|last wave end|shader clock" $out/timeline.txt; sed -n 3,16p $out/summary.txt
