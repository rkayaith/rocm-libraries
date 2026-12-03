#!/bin/bash
# val2.sh (inside the container, GPU 4): 300-launch stress (bitwise vs production) + negative control for the DYNS finals
cd /workspace; source asmlab/scripts/env.sh >/dev/null 2>&1
v() {  # SHAPE GRID LABEL KERNEL SLOTS
  IFS=_ read T H1 H2 <<< "$1"; cap=results/cap-$1/hipbmm; export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
  HIP_VISIBLE_DEVICES=0 RT_XROT=1 RT_SLOTS=$5 python3 patches/rt.py stress $cap --out results/stress-$3.json --iters 300 --v $3=p:$4:$2:0 2>&1 | grep -a -i -E "^STRESS|fault" | tail -2
  HIP_VISIBLE_DEVICES=0 RT_XROT=1 python3 patches/rt.py check $cap --out results/neg-$3.json --negative --no-real --v $3=p:$4:$2:0 2>&1 | grep -a -E "^$3 " | cut -c1-120
}
v 16384_6144_25600 256 dyn16s kernels/dyn16s.s 3
v 8192_6144_25600 256 dyn8s kernels/dyn8s.s 3
v 8192_6144_25600 256 xm8u kernels/xm8u.s 3
