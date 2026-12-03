#!/bin/bash
# chk.sh SHAPE TAG "LABEL=KERNEL:GRID ..." (inside container, GPU 4): strict + 20x determinism + bitwise vs production (out_sha256 / equal_golden)
cd /workspace; source asmlab/scripts/env.sh >/dev/null 2>&1
sh=$1; tag=$2; IFS=_ read T H1 H2 <<< "$sh"; cap=results/cap/hipbmm; [[ $sh != 8192_1280_8192 ]] && cap=results/cap-$sh/hipbmm
V=""; for x in $3; do l=${x%%=*}; r=${x#*=}; V="$V --v $l=p:${r%%:*}:${r#*:}:0"; done
ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 HIP_VISIBLE_DEVICES=0 RT_XROT=1 python3 patches/rt.py check $cap --out results/chk-$tag.json --no-real $V 2>&1 | grep -a -v -i "warn\|^\[aiter\]" | grep -a -E "^[a-z0-9_]+ \{|fault|Error" | cut -c1-400
