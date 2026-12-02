#!/bin/bash
# pmc.sh LABEL SPEC "CTR CTR ..." ...  -> per-dispatch medians (dispatches 3.., eager, 8 slots)
# Inside the container, cwd /workspace. One rocprofv3 pass per counter group.
set -u
label=$1 spec=$2; shift 2
cd /workspace; source asmlab/scripts/env.sh
for grp in "$@"; do
  out=/workspace/close512/results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-60)
  rm -rf $out; mkdir -p $out
  timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex "${ASMLAB_ATT_RE:-Cijk_|mxscale}" \
    -d $out -o p --output-format csv -- python3 asmlab/scripts/replay.py once "$spec" --slots 72 --iters 12 \
    > $out/run.log 2>&1
  python3 - "$out" <<'EOF'
import csv, glob, statistics, sys
from collections import defaultdict
d = defaultdict(lambda: defaultdict(float))
for p in glob.glob(sys.argv[1] + '/**/*counter_collection.csv', recursive=True):
    for r in csv.DictReader(open(p)):
        d[int(r['Dispatch_Id'])][r['Counter_Name']] += float(r['Counter_Value'])
ks = sorted(d)[3:]
for c in sorted({c for k in ks for c in d[k]}):
    print(f'  {c:40s} {statistics.median(d[k][c] for k in ks):14.1f}')
EOF
done
