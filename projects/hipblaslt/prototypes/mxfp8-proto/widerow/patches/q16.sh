#!/bin/bash
# q16.sh (host): after q15: NEG=1 builds (weight scales of the wrong K half) of the finals must fail (GPU 5)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q15DONE results/q15.log; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 512_2048_5120 qneg_a --v neg_ax4=pc:kernels/g/neg_ax4.s:160:0
dx bash patches/qchk.sh 512_1280_8192 qneg_b --v neg_bx6=pc:kernels/g/neg_bx6.s:256:0
dx bash patches/qchk.sh 128_6144_25600 qneg_c --v neg_e2=pc:kernels/g/neg_e2.s:200:0 --v neg_e3=pc:kernels/g/neg_e3.s:200:0
dx bash patches/qchk.sh 2048_5120_1152 qneg_n2048 --v neg_w1fc=pc:kernels/e/neg_w1fc.s:198:0x2008
dx bash patches/qchk.sh 512_5120_1152 qneg_n512 --v neg_w5c=pc:kernels/e/neg_w5c.s:240:0x80006
dx bash patches/qchk.sh 512_5120_1792 qneg_m1792 --v neg_h2c=pc:kernels/e/neg_h2c.s:224:0
echo Q16DONE
