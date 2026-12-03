#!/bin/bash
# final.sh (host side): repeated paired final runs, three compositions per shape (full forward, full reversed with 64 slots,
# chain-only with FlyDSL sweep), all gated on GPU 6 with full rotation.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m4096mid; cd $R
for sh in 512 2048; do S=${sh}_1280_4096
  bash patches/shape.sh time $S f1-$sh 2>&1 | grep -E '^\{|GATE'
  F="$(docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-m4096mid python3 patches/flysweep.py $sh 1280 4096 2>/dev/null) $(cat specs/$S.fly)"
  RT_SLOTS=64 RT_XROT=1 bash patches/timed.sh f2-$sh $S $(cat specs/rev-$sh.v) $F --v prod=plain:prod:0:0 2>&1 | grep -E '^\{|GATE'
  RT_XROT=1 bash patches/timed.sh f3-$sh $S --v prod=plain:prod:0:0 $(cat specs/chain-$sh.v) $F 2>&1 | grep -E '^\{|GATE'
done
