#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m0fix
while read s b; do
  [[ -f ../$s/m0fix/results/$b.json ]] && { echo "SKIP $s $b"; continue; }
  bash m0run.sh $s $b; rc=$?; echo "DONE $s $b rc=$rc"
  [[ $rc == 3 ]] && break
done < batches.txt
echo ALLDONE
