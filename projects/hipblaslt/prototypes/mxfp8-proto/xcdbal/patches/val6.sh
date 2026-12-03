#!/bin/bash
# val6.sh (inside the container, GPU 4): 300-launch stress + negative control for dp16, dp8 (DYNP finals) and the M=5120 N=8192 K=2048 x256 final
cd /workspace; source asmlab/scripts/env.sh >/dev/null 2>&1
v() {  # SHAPE GRID LABEL KERNEL SLOTS
  IFS=_ read T H1 H2 <<< "$1"; cap=results/cap-$1/hipbmm; export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
  HIP_VISIBLE_DEVICES=0 RT_XROT=1 RT_SLOTS=$5 python3 patches/rt.py stress $cap --out results/stress-$3.json --iters 300 --v $3=p:$4:$2:0 2>&1 | grep -a -i -E "^STRESS|fault" | tail -2
  HIP_VISIBLE_DEVICES=0 RT_XROT=1 python3 patches/rt.py check $cap --out results/neg-$3.json --negative --no-real --v $3=p:$4:$2:0 2>&1 | grep -a -E "^$3 " | cut -c1-120
}
v 16384_6144_25600 256 dp16 kernels/dp16.s 3
v 8192_6144_25600 256 dp8 kernels/dp8.s 3
v 8192_2048_5120 256 x256 kernels/p_x256_8192_2048_5120.s 23
v 8192_6144_25600 256 xm8u kernels/xm8u.s 3
v 16384_2048_5120 256 st16k kernels/o_st_16384_2048_5120.s 15
