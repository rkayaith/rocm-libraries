#!/bin/bash
# scr4.sh (host): one screening paired run per shape for DYNP (pipelined steal attempts)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/xcdbal; cd $R
SHAPE=16384_5120_1792 SAC=kernels/x_new_16384_5120_1792.s:224 FLYDROP="fs3" bash patches/mrun2.sh p3-1 7 1 "new=kernels/x_new_16384_5120_1792.s:224 dyn=kernels/o_dyn_16384_5120_1792.s:224 pdyn=kernels/p_dyn_16384_5120_1792.s:224 pd256=kernels/p_d256_16384_5120_1792.s:256"
SHAPE=8192_2048_5120 SAC=kernels/x_new_8192_2048_5120.s:160 bash patches/mrun2.sh p4-1 23 1 "new=kernels/x_new_8192_2048_5120.s:160 d256=kernels/o_d256_8192_2048_5120.s:256 pdyn=kernels/p_dyn_8192_2048_5120.s:160 pd256=kernels/p_d256_8192_2048_5120.s:256"
SHAPE=16384_2048_5120 SAC=kernels/o_st_16384_2048_5120.s:256 FLYDROP="fs3 fs4" bash patches/mrun2.sh p5-1 15 1 "st=kernels/o_st_16384_2048_5120.s:256 dyn=kernels/o_dyn_16384_2048_5120.s:256 pdyn=kernels/p_dyn_16384_2048_5120.s:256"
SHAPE=8192_6144_25600 SAC=kernels/dyn8s.s:256 FLYDROP="fs1 fs2 fs3 fs4" NUM=15 bash patches/mrun2.sh p8-1 3 1 "dyns=kernels/dyn8s.s:256 dp=kernels/dp8.s:256"
SHAPE=16384_6144_25600 SAC=kernels/dyn16s.s:256 FLYDROP="fs1 fs2 fs3 fs4" NUM=15 bash patches/mrun2.sh p16-1 3 1 "dyns=kernels/dyn16s.s:256 dp=kernels/dp16.s:256"
