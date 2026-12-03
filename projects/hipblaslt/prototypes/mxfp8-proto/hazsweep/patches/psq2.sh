#!/bin/bash
# psq2.sh: production stress, longer runs and a contention variant (dev GPU 7)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
for p in 32_5120_1152:16:1000000 128_5120_1152:16:1000000 512_5120_1152:16:1000000 2048_5120_1152:8:200000 512_6144_25600:8:100000 16384_2048_5120:4:50000; do
  IFS=: read sh ns n <<< "$p"
  echo "$(date -u +%T) $sh $(bash patches/prodstress.sh $sh ps2-$sh $ns $n | grep STRESS | cut -c1-230)"
done
for p in 32_5120_1152:16:200000 128_5120_1152:16:200000 512_5120_1152:16:200000 512_6144_25600:8:20000; do
  IFS=: read sh ns n <<< "$p"
  echo "$(date -u +%T) bg $sh $(PS_BG=4 bash patches/prodstress.sh $sh psbg-$sh $ns $n | grep STRESS | cut -c1-230)"
done
