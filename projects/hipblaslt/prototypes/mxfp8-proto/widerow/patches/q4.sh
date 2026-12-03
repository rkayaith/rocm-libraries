#!/bin/bash
# q4.sh (host): after q3, quick checks (GPU 5) of the wide-row kernels n2048b w1 and n512c w5
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q3DONE results/q3.log; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 2048_5120_1152 qw1 --v w1=p:kernels/e/w1.s:198:0x2008 --v c7=p:kernels/fin/n2048b_c7.s:198:0x2008
dx bash patches/qchk.sh 512_5120_1152 qw5 --v w5=p:kernels/e/w5.s:240:0x80006 --v a5=p:kernels/fin/n512c_a5.s:240:0x80006
echo Q4DONE
