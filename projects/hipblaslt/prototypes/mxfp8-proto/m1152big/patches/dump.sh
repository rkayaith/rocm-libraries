#!/bin/bash
# dump.sh SHAPE OUT LABEL=SPEC... (inside the container): dump prod + variants on the dev GPU and compare each with prod
cd /workspace; sh=$1; out=$2; shift 2; IFS=_ read T H1 H2 <<< "$sh"
export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 RT_XROT=1; source asmlab/scripts/env.sh > /dev/null 2>&1
a=(); for v in "$@"; do a+=(--v "$v"); done
HIP_VISIBLE_DEVICES=1 python3 patches/rt.py dump results/cap/hipbmm-$sh --out results/$out --v prod=plain:prod:0:0 "${a[@]}" --no-real 2>&1 | grep -a "dumped\|rror"
for v in "$@"; do l=${v%%=*}; echo "== $l"; python3 patches/${CMP:-cmpm.py} results/$out.$l.bin results/$out.prod.bin $T; done
