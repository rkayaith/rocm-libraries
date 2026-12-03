#!/bin/bash
# q5.sh (host): checks (GPU 5) of the leave-one-out and wide-row variants, wide-row screening at n2048b / n512c, then three
# paired final runs per gen128 shape (fwd / rev / shuf).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 512_2048_5120 qlo_a $(grep -o -- '--v la[^ ]*' specs/lo.txt | tr '\n' ' ')
dx bash patches/qchk.sh 512_1280_8192 qlo_b $(grep -o -- '--v lb[^ ]*' specs/lo.txt | tr '\n' ' ')
dx bash patches/qchk.sh 2048_5120_1152 qw1b --v w1b=p:kernels/e/w1b.s:198:0x2008 --v w1f=p:kernels/e/w1f.s:198:0x2008
dx bash patches/qchk.sh 512_5120_1152 qw5b --v w5b=p:kernels/e/w5b.s:240:0x80006
bash patches/pr.sh Wn2048 2048_5120_1152 fwd specs/Wn2048.txt
bash patches/pr.sh Wn512 512_5120_1152 fwd specs/Wn512.txt
for o in fwd rev shuf; do
  bash patches/pr.sh FA-$o 512_2048_5120 $o specs/finA.txt
  bash patches/pr.sh FB-$o 512_1280_8192 $o specs/finB.txt
done
for o in fwd rev shuf; do bash patches/pr.sh FC-$o 128_6144_25600 $o specs/finC.txt; done
echo Q5DONE
