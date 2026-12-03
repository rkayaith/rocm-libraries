#!/bin/bash
# q4.sh: route512 activation-SRD fix: validation, then paired timing (after the earlier timing queues)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
bash patches/batch.sh val r512fix
cp -n results/chk-r512fix.json results/chk-r512fixx.json
while pgrep -f "after.sh|more.sh|batch.sh time (m32b|prod|n2048b-hs)" > /dev/null; do sleep 20; done
MODES=s RUNS="1 2 3 4 5" bash patches/batch.sh time r512fix
MODES=x RUNS="1 2 3 4 5" bash patches/batch.sh time r512fixx
