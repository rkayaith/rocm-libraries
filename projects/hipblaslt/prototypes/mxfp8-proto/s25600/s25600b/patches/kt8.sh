#!/bin/bash
# kt8.sh LABEL ITERS SPEC... : rocprofv3 kernel trace of eager launches (pair.py once, shared inputs, timing GPU);
# prints per-kernel median / p10 / p90 dispatch duration (ns) over the last ITERS-4 dispatches of each kernel.
set -u
cd /workspace; source asmlab/scripts/env.sh
export ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_LIB=/opt/rocm ASMLAB_WROWS=32
label=$1 it=$2; shift 2
out=/workspace/results/kt/$label; rm -rf $out; mkdir -p $out
HIP_VISIBLE_DEVICES=0 timeout -s KILL 600 rocprofv3 --kernel-trace --output-format csv -d $out -o kt -- \
  python3 patches/pair.py once "$@" --iters $it --out $out/once.json > $out/run.log 2>&1
echo "rc=$?"
python3 - $(find $out -name '*kernel_trace.csv' | head -1) $it <<'PY'
import csv, statistics, sys
from collections import defaultdict
d = defaultdict(list)
for r in csv.DictReader(open(sys.argv[1])):
    d[r['Kernel_Name'][:60]].append(int(r['End_Timestamp']) - int(r['Start_Timestamp']))
for k, v in d.items():
    v = v[4:]
    if len(v) < 10:
        continue
    q = statistics.quantiles(v, n=10)
    print(f'{k:60s} n={len(v)} median {statistics.median(v):.0f} p10 {q[0]:.0f} p90 {q[-1]:.0f}')
PY
