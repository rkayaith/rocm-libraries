#!/bin/bash
# q2.sh (host): gated paired screening runs of the gen128 shapes (midgap steps one at a time on the coverage kernel) and the
# 1-KB-contiguous copy diagnostics (wrong output) of the other LDS-DMA activation finals; GPU 5.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
bash patches/pr.sh sA 512_2048_5120 fwd specs/a5120.txt
bash patches/pr.sh sB 512_1280_8192 fwd specs/b8192.txt
bash patches/pr.sh sC 128_6144_25600 fwd specs/c128.txt
bash patches/pr.sh Dn2048 2048_5120_1152 fwd specs/Dn2048.txt
bash patches/pr.sh Dn512 512_5120_1152 fwd specs/Dn512.txt
bash patches/pr.sh Dq8 8192_5120_1152 fwd specs/Dq8.txt
bash patches/pr.sh Dq16 16384_5120_1152 fwd specs/Dq16.txt
bash patches/pr.sh D8192 8192_1280_8192 fwd specs/D8192.txt
bash patches/pr.sh Dl512 512_6144_25600 fwd specs/Dl512.txt
echo Q2DONE
