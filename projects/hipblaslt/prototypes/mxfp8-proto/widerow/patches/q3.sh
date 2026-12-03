#!/bin/bash
# q3.sh (host): quick checks of the stacked gen128 candidates (GPU 5); corrected copy diagnostics (same unique bytes, 1 KB
# contiguous per copy) of the other finals; stacked gen128 screening runs.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 512_2048_5120 qa2 $(grep -o -- '--v a[^ ]*' specs/a2.txt | tr '\n' ' ')
dx bash patches/qchk.sh 512_1280_8192 qb2 $(grep -o -- '--v b[^ ]*' specs/b2.txt | tr '\n' ' ')
dx bash patches/qchk.sh 128_6144_25600 qc2 $(grep -o -- '--v c[^ ]*' specs/c2.txt | tr '\n' ' ')
bash patches/pr.sh En2048 2048_5120_1152 fwd specs/En2048.txt
bash patches/pr.sh En512 512_5120_1152 fwd specs/En512.txt
bash patches/pr.sh Eq8 8192_5120_1152 fwd specs/Eq8.txt
bash patches/pr.sh Eq16 16384_5120_1152 fwd specs/Eq16.txt
bash patches/pr.sh sA2 512_2048_5120 rev specs/a2r.txt
bash patches/pr.sh sB2 512_1280_8192 rev specs/b2r.txt
bash patches/pr.sh sC2 128_6144_25600 rev specs/c2r.txt
bash patches/pr.sh E8192 8192_1280_8192 fwd specs/E8192.txt
bash patches/pr.sh El512 512_6144_25600 fwd specs/El512.txt
echo Q3DONE
