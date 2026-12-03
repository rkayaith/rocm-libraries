#!/bin/bash
# final2.sh (host side): repeated paired final runs with the timer-order artifact handled (coordinator 2026-12-03): prod is
# always followed by a sacrificial copy of a chain kernel ('sac', never reported); three orders per shape:
# r1 forward (chain, LOO, tried, diagnostics), r2 shuffled with 64 slots, r3 chain only reversed. FlyDSL calls come after all
# hipBLASLt-side variants in rt.py.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m4096mid; cd $R
for sh in 512 2048; do S=${sh}_1280_4096; d=$([[ $sh == 512 ]] && echo c512/n2 || echo c2048/m5)
  P="--v prod=plain:prod:0:0 --v sac=p:kernels/$d.s:256:0"
  F="$(docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-m4096mid python3 patches/flysweep.py $sh 1280 4096 2>/dev/null) $(cat specs/$S.fly)"
  RT_XROT=1 bash patches/timed.sh g1-$sh $S $P $(cat specs/$S.txt) $F 2>&1 | grep -E '^\{|GATE'
  RT_SLOTS=64 RT_XROT=1 bash patches/timed.sh g2-$sh $S $P $(cat specs/shuf-$sh.v) $F 2>&1 | grep -E '^\{|GATE'
  RT_XROT=1 bash patches/timed.sh g3-$sh $S $P $(cat specs/chainrev-$sh.v) $F 2>&1 | grep -E '^\{|GATE'
done
