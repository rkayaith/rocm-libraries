#!/bin/bash
# batch8.sh (host): split-accumulator / xmask candidates vs the finals (2 orders), then the discarded diagnostics
cd "$(dirname "$0")/.."
while read sh sac vs; do
  [[ -z $sh || $sh == \#* || $sh == 32_* ]] && continue; IFS=_ read T H1 M <<< "$sh"
  X="fa"; [[ $T == 4 && $H1 == 5120 ]] && X="fa fm fam"
  for r in 2 3; do bash patches/waitidle.sh; python3 patches/tx.py a$r-$sh $sh $r $sac $sac $X | grep -E "PASS|DISCARD|FAILED" | sed -E "s/'f[a-z]*[0-9]+': [0-9.]+, //g; s/gate.*//"; done
done < patches/final.txt
while read sh sac vs; do
  [[ -z $sh || $sh == \#* ]] && continue; [[ -f results/dfin-$sh.json ]] && continue; IFS=_ read T H1 M <<< "$sh"
  if [[ $T == 32 ]]; then D="dgfE dgfA dgfB dgfAB"; else D="dg2/m${M}_n${T}_E dg2/m${M}_n${T}_W dg2/m${M}_n${T}_M dg2/m${M}_n${T}_L dg2/m${M}_n${T}_A"; fi
  bash patches/waitidle.sh; python3 patches/tx.py dfin-$sh $sh 1 $sac $sac $D | grep -E "PASS|DISCARD|FAILED" | sed -E "s/'f[a-z]*[0-9]+': [0-9.]+, //g; s/gate.*//"
done < patches/final.txt
