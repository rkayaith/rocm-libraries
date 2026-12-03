#!/bin/bash
# batch7.sh (host): after the final runs: 300-launch bitwise stress + negative controls of every final (GPU 6), attribution
# diagnostics at the finals (one paired run each)
cd "$(dirname "$0")/.."
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2
while read sh sac vs; do
  [[ -z $sh || $sh == \#* ]] && continue; IFS=_ read T H1 M <<< "$sh"
  if [[ $T == 32 ]]; then
    docker exec -e RT_STRESS=300 -e MS=$M -w /workspace $C bash patches/vn.sh check6 vs-$sac $sac
    docker exec -e MS=$M -w /workspace $C bash patches/vn.sh neg6 vn-$sac $sac
  else
    docker exec -e RT_STRESS=300 -e MS=$M -e NS=$T -w /workspace $C bash patches/vb.sh check6 vs-$sac $sac
    docker exec -e MS=$M -e NS=$T -w /workspace $C bash patches/vb.sh neg6 vn-$sac $sac
  fi
done < patches/final.txt
echo validated
while read sh sac vs; do
  [[ -z $sh || $sh == \#* ]] && continue; IFS=_ read T H1 M <<< "$sh"
  if [[ $T == 32 ]]; then D="dgfE dgfA dgfB dgfAB"; else D="dg2/m${M}_n${T}_E dg2/m${M}_n${T}_W dg2/m${M}_n${T}_M dg2/m${M}_n${T}_L dg2/m${M}_n${T}_A"; fi
  python3 patches/tx.py dfin-$sh $sh 1 $sac $sac $D | grep -E "PASS|DISCARD|FAILED" | sed -E "s/'f[sx][0-9]+': [0-9.]+, //g; s/gate.*//"
done < patches/final.txt
