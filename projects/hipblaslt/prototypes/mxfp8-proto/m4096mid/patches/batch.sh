#!/bin/bash
# batch.sh MODE PREFIX SHAPE... (host side, nohup): shape.sh MODE SHAPE PREFIX-SHAPE for each shape, output to results/logs/PREFIX-SHAPE.log
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m4096mid
mode=$1; pre=$2; shift 2; mkdir -p $R/results/hlogs
for sh in "$@"; do
  bash $R/patches/shape.sh $mode $sh $pre-$sh > $R/results/hlogs/$pre-$sh.log 2>&1
  echo "$(date -u +%T) $mode $sh $(grep -c "ok': True" $R/results/hlogs/$pre-$sh.log) ok, $(grep -c "ok': False" $R/results/hlogs/$pre-$sh.log) fail, $(grep GATE $R/results/hlogs/$pre-$sh.log)"
done
