#!/bin/bash
# q7.sh: code-placement sweeps (validation on GPU 7 with 50-launch stress, timing on GPU 5, full rotation, 3 runs), then
# the fault tests on GPU 5.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
RT_STRESS=50 bash patches/batch.sh val pad-n2048b pad-s25600b pad-l512
while pgrep -f "^bash patches/(q4.sh|q6.sh|more.sh|after.sh|batch.sh time n2048b-al)" > /dev/null; do sleep 20; done
MODES=x RUNS="1 2 3" bash patches/batch.sh time pad-n2048b pad-s25600b pad-l512
bash patches/oobsize.sh > results/hlogs/oobsize.log 2>&1
bash patches/oob.sh specs/oobbase.txt > results/hlogs/oob-base.log 2>&1
