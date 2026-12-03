#!/bin/bash
# kt.sh LABEL MODE RT-ARGS... (inside the container) rocprofv3 kernel trace of rt.py MODE (once: eager; time: graph replay)
# on GPU 5 -> results/kt/LABEL/*.csv; prints per-kernel duration medians and the median start-to-start gap.
cd /workspace; label=$1; mode=$2; shift 2
out=/workspace/results/kt/$label; rm -rf $out; mkdir -p $out
HIP_VISIBLE_DEVICES=0 timeout -s KILL 600 rocprofv3 --kernel-trace --output-format csv -d $out -o kt -- \
  python3 patches/rt.py $mode results/cap/hipbmm --out $out/rt.json "$@" > $out/run.log 2>&1
echo "rc=$?"
python3 patches/kt_sum.py $(find $out -name '*kernel_trace.csv' | head -1)
