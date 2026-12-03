#!/bin/bash
# q4: n2048b + m1792n512 chain validation and paired runs (both bindings): forward, reversed, AB subset, 3 rounds
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
for s in n2048 m1792; do
  RT_STRESS=300 bash patches/hz.sh check chain-$s chk-chain-$s > results/hlogs/chk-chain-$s.log 2>&1; date -u >> results/hlogs/chk-chain-$s.log
  bash patches/hz.sh neg chain-$s neg-chain-$s > results/hlogs/neg-chain-$s.log 2>&1
done
R2="prod,zz,b0b,c7,b2,b0,flydsl"; R3="prod,zz,g0b,h2,g1,g0,f1,flydsl"
for r in 1 2 3; do for t in timex times; do
  bash patches/hz.sh $t chain-n2048 ${t}$r-chain-n2048 2>&1 | grep -E "^\{|GATE"
  RT_ORDER=$R2 bash patches/hz.sh $t chain-n2048 ${t}$r-chainr-n2048 2>&1 | grep -E "^\{|GATE"
  bash patches/hz.sh $t chainab-n2048 ${t}$r-chainab-n2048 2>&1 | grep -E "^\{|GATE"
  bash patches/hz.sh $t chain-m1792 ${t}$r-chain-m1792 2>&1 | grep -E "^\{|GATE"
  RT_ORDER=$R3 bash patches/hz.sh $t chain-m1792 ${t}$r-chainr-m1792 2>&1 | grep -E "^\{|GATE"
  bash patches/hz.sh $t chainab-m1792 ${t}$r-chainab-m1792 2>&1 | grep -E "^\{|GATE"
done; done
echo Q4DONE
