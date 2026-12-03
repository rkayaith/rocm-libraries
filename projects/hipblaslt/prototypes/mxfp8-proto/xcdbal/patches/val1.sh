#!/bin/bash
# val1.sh (host): 3 paired runs each, M=25600 N=16384 / N=8192 K=6144: static finals vs DYNS (scalar-atomic dynamic tile queues), FlyDSL best
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/xcdbal; cd $R
for r in 1 2 3; do
  SHAPE=16384_6144_25600 SAC=kernels/x_new_16384_6144_25600.s:256 FLYDROP="fs3 fs1 fs4" NUM=15 bash patches/mrun2.sh v16-$r 3 $(( r * 2 )) "new=kernels/x_new_16384_6144_25600.s:256 dyns=kernels/dyn16s.s:256"
  SHAPE=8192_6144_25600 SAC=kernels/x_new_8192_6144_25600.s:3200 FLYDROP="fs1 fs2 fs3" NUM=15 bash patches/mrun2.sh v8-$r 3 $(( r * 3 )) "new=kernels/x_new_8192_6144_25600.s:3200 xmu=kernels/xm8u.s:256 dyns=kernels/dyn8s.s:256"
done
