#!/bin/bash
# gen_all.sh: generate every cfg/g*.yaml (one kernel each) sequentially
cd /workspace
for f in cfg/g*.yaml; do n=$(basename $f .yaml); echo "== $n"; bash patches/gen.sh $n 2>&1 | grep -E "rc=|AssertionError|reject" | head -3; done
