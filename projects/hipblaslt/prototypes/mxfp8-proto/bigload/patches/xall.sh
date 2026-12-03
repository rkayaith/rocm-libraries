#!/bin/bash
# xall.sh RUN ROT (host): one paired run per other shape (xrun2.sh), tags x<RUN>-SHAPE
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/bigload
run=$1; rot=$2
while read sh g s; do bash $R/patches/xrun2.sh $sh $g x$run-$sh $s $rot; done <<'L'
16384_1280_8192 256 20
16384_1280_4096 256 24
8192_1280_4096 256 40
2048_6144_25600 200 4
16384_5120_1792 224 7
8192_5120_1792 224 12
8192_2048_5120 160 23
2048_1280_8192 256 46
2048_2048_5120 160 41
16384_6144_25600 256 3
8192_6144_25600 3200 3
L
