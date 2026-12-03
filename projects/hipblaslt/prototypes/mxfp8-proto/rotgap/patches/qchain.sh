#!/bin/bash
# qchain.sh: n512c chain validation + paired runs (both bindings): forward, reversed order, AB subset
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap bash -c "source asmlab/scripts/env.sh >/dev/null 2>&1; bash patches/chain512.sh" 2>&1 | grep -v HAZFIX
RT_STRESS=300 bash patches/hz.sh check chain-n512 chk-chain-n512 > results/hlogs/chk-chain-n512.log 2>&1
bash patches/hz.sh neg chain-n512 neg-chain-n512 > results/hlogs/neg-chain-n512.log 2>&1
for r in 1 2 3; do for t in timex times; do
  bash patches/hz.sh $t chain-n512 ${t}$r-chain-n512 2>&1 | grep -E "^\{|GATE"
  RT_ORDER=prod,zz,a0b,a5,a4,a3,a2,a1,a0,f12,f9,flydsl bash patches/hz.sh $t chain-n512 ${t}$r-chainr-n512 2>&1 | grep -E "^\{|GATE"
  bash patches/hz.sh $t chainab-n512 ${t}$r-chainab-n512 2>&1 | grep -E "^\{|GATE"
done; done
