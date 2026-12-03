#!/bin/bash
# q15.sh (host): after q14: check (GPU 5) of the fixed m1792n512 compact-scale kernel, then 3 paired final runs
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q14DONE results/q14.log; do sleep 20; done
docker exec -w /workspace $C bash patches/qchk.sh 512_5120_1792 qcs1792b --v h2c=pc:kernels/e/h2c.s:224:0 | tee results/q15a.txt
if grep -q "h2c {'ok': True" results/q15a.txt; then
  for o in fwd rev shuf; do bash patches/pr.sh JM-$o 512_5120_1792 $o specs/finM1792c.txt; done
fi
echo Q15DONE
