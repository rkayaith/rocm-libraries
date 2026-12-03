#!/bin/bash
# val.sh SHAPE TAG SPECFILE [GPU] (container): validation of validated (GPU-5-checked) kernels on dev GPU 7 (HIP 1) by default:
# strict probe on every slot, 20x determinism, bitwise vs production, 300-launch bitwise stress over the rotating slots
# (RT_STRESS), then the rolled-weight-scale negative control.
cd /workspace; sh=$1; tag=$2; f=$3; g=${4:-1}
IFS=_ read T H1 H2 <<< "$sh"; export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
source asmlab/scripts/env.sh > /dev/null 2>&1
HIP_VISIBLE_DEVICES=$g RT_BUS=f9 RT_XROT=1 RT_STRESS=300 python3 patches/rt.py check results/cap/hipbmm-$sh --out results/val-$tag.json --no-real $(cat $f) 2>&1 | grep -a -E "^[a-z0-9_]+ (\{|stress)" | cut -c1-260
HIP_VISIBLE_DEVICES=$g RT_BUS=f9 RT_XROT=1 python3 patches/rt.py check results/cap/hipbmm-$sh --out results/neg-$tag.json --negative --no-real $(cat $f) 2>&1 | grep -a -E "^[a-z0-9_]+ \{" | cut -c1-140
