#!/bin/bash
# q13.sh (host): after q12: checks (GPU 5) of the compact-scale kernels (n512c, m1792n512, n2048b leave-one-out), then 3 final runs
# per shape: n2048b (c7, w1, w1f, w1fc, LOO), n512c (a5, w5, w5c, a5c), m1792n512 (h2, h2c, h2nt)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q12DONE results/q12.log; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 512_5120_1152 qcs512 --v w5c=pc:kernels/e/w5c.s:240:0x80006 --v a5c=pc:kernels/e/a5c.s:240:0x80006 | tee results/q13a.txt
dx bash patches/qchk.sh 512_5120_1792 qcs1792 --v h2c=pc:kernels/e/h2c.s:224:0 | tee results/q13b.txt
dx bash patches/qchk.sh 2048_5120_1152 qlo2048 --v lo1=pc:kernels/e/lo1.s:198:0x2008 --v lo2=pc:kernels/e/lo2.s:198:0x2008
for o in fwd rev shuf; do
  bash patches/pr.sh JN-$o 2048_5120_1152 $o specs/finN2048d.txt
  grep -q "w5c {'ok': True" results/q13a.txt && bash patches/pr.sh J5-$o 512_5120_1152 $o specs/finN512c.txt
  grep -q "h2c {'ok': True" results/q13b.txt && bash patches/pr.sh JM-$o 512_5120_1792 $o specs/finM1792c.txt
done
echo Q13DONE
