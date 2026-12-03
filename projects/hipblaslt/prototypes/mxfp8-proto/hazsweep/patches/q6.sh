#!/bin/bash
# q6.sh: after every timing queue on GPU 5: s25600b scheduled-fix timing, n2048b alignment diagnostic (full rotation), then
# fault tests (guard buffers) on GPU 5.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
[[ -f results/chk-s25600b-hs.json ]] || bash patches/batch.sh val s25600b-hs
bash patches/batch.sh val n2048b-al
while pgrep -f "^bash patches/(q4.sh|more.sh|after.sh)" > /dev/null; do sleep 20; done
RUNS="1 2 3 4 5" bash patches/batch.sh time s25600b-hs
MODES=x RUNS="1 2 3 4 5" bash patches/batch.sh time n2048b-al
bash patches/oobsize.sh > results/hlogs/oobsize.log 2>&1
bash patches/oob.sh specs/oobbase.txt > results/hlogs/oob-base.log 2>&1
