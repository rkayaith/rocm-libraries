#!/bin/bash
# val.sh (container): validation of every chain / leave-one-out / tried row of both shapes on dev GPU 7 (validated kernels only):
# strict probe on every slot, 20x determinism, bitwise vs production, 300-launch bitwise stress over the rotating slots
# (RT_STRESS), workspace zero invariant (split-exchange rows), then the rolled-weight-scale negative control; NEG=1 builds.
cd /workspace
for S in 2048_5120_1792 128_2048_5120; do IFS=_ read T H1 H2 <<< "$S"; export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
  source asmlab/scripts/env.sh > /dev/null 2>&1
  f=$([[ $S == 2048_5120_1792 ]] && echo specs/fin2048.v || echo specs/fin128.v); n=$([[ $S == 2048_5120_1792 ]] && echo 2048 || echo 128)
  HIP_VISIBLE_DEVICES=1 RT_XROT=1 RT_STRESS=300 python3 patches/rt.py check results/cap/hipbmm-$S --out results/val-$n.json --no-real $(cat $f) 2>&1 | grep -a -E "^[a-z0-9_]+ (\{|stress)" | cut -c1-260
  HIP_VISIBLE_DEVICES=1 RT_XROT=1 python3 patches/rt.py check results/cap/hipbmm-$S --out results/neg-$n.json --negative --no-real $(cat $f) 2>&1 | grep -a -E "^[a-z0-9_]+ \{" | cut -c1-120
done
