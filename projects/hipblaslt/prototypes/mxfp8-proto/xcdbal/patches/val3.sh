#!/bin/bash
# val3.sh (host): 3 paired runs per other large-N shape: static final vs DYNS (dynamic-tile-queues), FlyDSL flysweep neighbours + tuned, best per run
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/xcdbal; cd $R
for r in 1 2 3; do
  SHAPE=16384_1280_8192 SAC=kernels/x_new_16384_1280_8192.s:256 bash patches/mrun2.sh o1-$r 20 $(( r * 2 )) "new=kernels/x_new_16384_1280_8192.s:256 ns=kernels/o_ns_16384_1280_8192.s:256 dyn=kernels/o_dyn_16384_1280_8192.s:256"
  SHAPE=16384_1280_4096 SAC=kernels/x_new_16384_1280_4096.s:256 bash patches/mrun2.sh o2-$r 24 $(( r * 2 )) "new=kernels/x_new_16384_1280_4096.s:256 ns=kernels/o_ns_16384_1280_4096.s:256 dyn=kernels/o_dyn_16384_1280_4096.s:256"
  SHAPE=16384_5120_1792 SAC=kernels/x_new_16384_5120_1792.s:224 bash patches/mrun2.sh o3-$r 7 $(( r * 2 )) "new=kernels/x_new_16384_5120_1792.s:224 dyn=kernels/o_dyn_16384_5120_1792.s:224 d256=kernels/o_d256_16384_5120_1792.s:256"
  SHAPE=8192_2048_5120 SAC=kernels/x_new_8192_2048_5120.s:160 bash patches/mrun2.sh o4-$r 23 $(( r * 2 )) "new=kernels/x_new_8192_2048_5120.s:160 dyn=kernels/o_dyn_8192_2048_5120.s:160 d256=kernels/o_d256_8192_2048_5120.s:256"
  SHAPE=16384_2048_5120 SAC=kernels/big16k_16384_2048_5120.s:256 bash patches/mrun2.sh o5-$r 15 $(( r * 2 )) "big16k=kernels/big16k_16384_2048_5120.s:256 st=kernels/o_st_16384_2048_5120.s:256 dyn=kernels/o_dyn_16384_2048_5120.s:256"
done
