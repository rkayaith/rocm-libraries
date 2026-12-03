#!/bin/bash
# psq.sh: production stress queue (after batch val finishes), dev GPU 7
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
while pgrep -f "batch.sh val" > /dev/null; do sleep 20; done
for p in 32_5120_1152:16:200000 128_5120_1152:16:200000 512_5120_1152:16:200000 2048_5120_1152:8:50000 512_6144_25600:8:20000 16384_2048_5120:4:20000; do
  IFS=: read sh ns n <<< "$p"
  echo "$(date -u +%T) $sh $(bash patches/prodstress.sh $sh ps-$sh $ns $n | grep STRESS | cut -c1-260)"
done
