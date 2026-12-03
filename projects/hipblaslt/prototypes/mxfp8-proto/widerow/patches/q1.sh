#!/bin/bash
# q1.sh (host): quick checks of the gen128 screening kernels (GPU 5), then one gated paired screening run per gen128 shape
# and the 1-KB-contiguous copy diagnostics of the other LDS-DMA activation finals.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 512_2048_5120 qa $(grep -o -- '--v a[^ ]*' specs/a5120.txt | tr '\n' ' ')
dx bash patches/qchk.sh 512_1280_8192 qb $(grep -o -- '--v b[^ ]*' specs/b8192.txt | tr '\n' ' ')
dx bash patches/qchk.sh 128_6144_25600 qc $(grep -o -- '--v c[^ ]*' specs/c128.txt | tr '\n' ' ')
echo QCHK_DONE
