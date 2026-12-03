#!/bin/bash
# val.sh (inside the container, GPU 4): 300-launch stress over the rotating slots + negative control for the kept kernels
cd /workspace; source asmlab/scripts/env.sh >/dev/null 2>&1
v() {  # SHAPE GRID LABEL KERNEL SLOTS
  IFS=_ read T H1 H2 <<< "$1"; cap=results/cap/hipbmm; [[ $1 != 8192_1280_8192 ]] && cap=results/cap-$1/hipbmm
  export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
  HIP_VISIBLE_DEVICES=0 RT_XROT=1 RT_SLOTS=$5 python3 patches/rt.py stress $cap --out results/stress-$3.json --iters 300 --v $3=p:$4:$2:0 2>&1 | grep -a -i -E "stress|mismatch|fault" | tail -2
  HIP_VISIBLE_DEVICES=0 RT_XROT=1 python3 patches/rt.py check $cap --out results/neg-$3.json --negative --no-real --v $3=p:$4:$2:0 2>&1 | grep -a -E "^$3 " | cut -c1-120
}
v 8192_1280_8192 256 b3 kernels/b3.s 32
while read sh g s; do v $sh $g new-$sh kernels/x_new_$sh.s $s; done <<'L'
16384_1280_8192 256 20
16384_1280_4096 256 24
8192_1280_4096 256 40
2048_6144_25600 200 4
16384_5120_1792 224 7
8192_2048_5120 160 23
2048_1280_8192 256 46
2048_2048_5120 160 41
16384_6144_25600 256 3
8192_6144_25600 3200 3
L
