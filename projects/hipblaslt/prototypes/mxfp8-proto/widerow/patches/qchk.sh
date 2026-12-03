#!/bin/bash
# qchk.sh SHAPE OUT rt.py-args... (inside the container): quick strict/determinism/bitwise check on timing GPU 5 (midgap: unvalidated kernels only on GPU 5) (no FlyDSL calls unless --flyk given)
cd /workspace; sh=$1; out=$2; shift 2
IFS=_ read T H1 H2 <<< "$sh"
export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
source asmlab/scripts/env.sh > /dev/null 2>&1
HIP_VISIBLE_DEVICES=0 RT_XROT=1 python3 patches/rt.py check results/cap/hipbmm-$sh --out results/$out.json --no-real "$@" 2>&1 | grep -a -E "^[a-z0-9_]+ \{|stress|fault|Error|error" | sed -E "s/'max_err_over_bound': [0-9.e-]+, //; s/'repeat': 20, //"
