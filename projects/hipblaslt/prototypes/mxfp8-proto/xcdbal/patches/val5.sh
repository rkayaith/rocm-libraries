#!/bin/bash
# val5.sh (host): 3 paired runs: persistent grid 256 with an uneven static split (x256) where bigload's grid leaves CUs idle; M=25600 N=8192 chain with the rebuilt xmu
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/xcdbal; cd $R
for r in 1 2 3; do
  SHAPE=8192_2048_5120 SAC=kernels/x_new_8192_2048_5120.s:160 bash patches/mrun2.sh y4-$r 23 $(( r * 2 )) "new=kernels/x_new_8192_2048_5120.s:160 x256=kernels/p_x256_8192_2048_5120.s:256 pd256=kernels/p_d256_8192_2048_5120.s:256"
  SHAPE=16384_5120_1792 SAC=kernels/x_new_16384_5120_1792.s:224 FLYDROP="fs3" bash patches/mrun2.sh y3-$r 7 $(( r * 2 )) "new=kernels/x_new_16384_5120_1792.s:224 x256=kernels/u_x256_16384_5120_1792.s:256"
  SHAPE=2048_6144_25600 SAC=kernels/x_new_2048_6144_25600.s:200 FLYDROP="fs1 fs3" bash patches/mrun2.sh y2-$r 4 $(( r * 2 )) "new=kernels/x_new_2048_6144_25600.s:200 x256=kernels/u_x256_2048_6144_25600.s:256"
  SHAPE=8192_6144_25600 SAC=kernels/dp8.s:256 FLYDROP="fs1 fs2 fs3" NUM=15 bash patches/mrun2.sh y8-$r 3 $(( r * 3 )) "new=kernels/x_new_8192_6144_25600.s:3200 xmu=kernels/xm8u.s:256 dp=kernels/dp8.s:256"
done
