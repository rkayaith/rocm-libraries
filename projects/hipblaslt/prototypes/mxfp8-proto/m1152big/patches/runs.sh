#!/bin/bash
# runs.sh (host, nohup): paired chain runs u1..u3 per shape (slot counts auto / 12 / 16, all >= 400 MiB)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m1152big
cd $R
for r in ${RUNS:-1 2 3}; do for sh in 8192_5120_1152 16384_5120_1152; do
  case $r in 1) sl=;; 2) sl=12;; 3) sl=16;; esac
  RT_SLOTS=$sl bash patches/shape.sh time $sh u$r-$sh > results/hlogs/u$r-$sh.log 2>&1
done; done
