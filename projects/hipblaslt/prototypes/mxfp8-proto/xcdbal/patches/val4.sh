#!/bin/bash
# val4.sh (host): 3 paired runs: DYNP finals (M=25600 N=8192/16384 K=6144, M=5120 N=8192 K=2048)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/xcdbal; cd $R
for r in 1 2 3; do
  SHAPE=8192_6144_25600 SAC=kernels/dyn8s.s:256 FLYDROP="fs1 fs2 fs3" NUM=15 bash patches/mrun2.sh w8-$r 3 $(( r * 3 )) "new=kernels/x_new_8192_6144_25600.s:3200 xmu=kernels/xm8u.s:256 dyns=kernels/dyn8s.s:256 dp=kernels/dp8.s:256"
  SHAPE=16384_6144_25600 SAC=kernels/dyn16s.s:256 FLYDROP="fs3 fs1 fs4" NUM=15 bash patches/mrun2.sh w16-$r 3 $(( r * 2 )) "new=kernels/x_new_16384_6144_25600.s:256 dyns=kernels/dyn16s.s:256 dp=kernels/dp16.s:256"
  SHAPE=8192_2048_5120 SAC=kernels/x_new_8192_2048_5120.s:160 bash patches/mrun2.sh w4-$r 23 $(( r * 3 )) "new=kernels/x_new_8192_2048_5120.s:160 x256=kernels/p_x256_8192_2048_5120.s:256 d256=kernels/o_d256_8192_2048_5120.s:256 pd256=kernels/p_d256_8192_2048_5120.s:256"
done
