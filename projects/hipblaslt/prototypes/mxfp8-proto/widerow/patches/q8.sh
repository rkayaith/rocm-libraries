#!/bin/bash
# q8.sh (host): after q7: checks (GPU 5), three paired final runs at n2048b (wide rows, weights first, grouped copies, compact
# scales + leave-one-out) and n512c (wide rows), m1792n512 screening (nt weights, issue order)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q7DONE results/q7.log; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 2048_5120_1152 qn2048c --v w1bfc=pc:kernels/e/w1bfc.s:198:0x2008 --v lo_wide=pc:kernels/e/lo_wide.s:198:0x2008 --v lo_wf=pc:kernels/e/lo_wf.s:198:0x2008
dx bash patches/qchk.sh 512_5120_1792 qm1792 --v h2nt=p:kernels/e/h2nt.s:224:0 --v h2b4=p:kernels/e/h2b4.s:224:0
bash patches/pr.sh Sm1792 512_5120_1792 fwd specs/Sm1792.txt
for o in fwd rev shuf; do
  bash patches/pr.sh GN-$o 2048_5120_1152 $o specs/finN2048b.txt
  bash patches/pr.sh G5-$o 512_5120_1152 $o specs/finN512.txt
done
echo Q8DONE
