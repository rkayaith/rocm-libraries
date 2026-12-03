#!/bin/bash
# q6.sh (host): after q5: checks (GPU 5) of the new n2048b / n512c variants, three paired n2048b final runs, n512c wide-row screening
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q5DONE results/q5.log; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 2048_5120_1152 qn2048 --v c7f=p:kernels/e/c7f.s:198:0x2008 --v w1bf=p:kernels/e/w1bf.s:198:0x2008
dx bash patches/qchk.sh 512_5120_1152 qn512 --v w5s10=p:kernels/e/w5s10.s:240:0x80006 --v w5p1=p:kernels/e/w5p1.s:240:0x80006 --v w5o=p:kernels/e/w5o.s:240:0x80006
bash patches/pr.sh Wn512b 512_5120_1152 fwd specs/Wn512b.txt
for o in fwd rev shuf; do bash patches/pr.sh FN-$o 2048_5120_1152 $o specs/finN2048.txt; done
echo Q6DONE
