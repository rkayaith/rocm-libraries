#!/bin/bash
# q5.sh: vmcnt-ordering fixes: validation on dev GPU 7 (big16k with 2000-launch stress), then paired timing after q4
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
while pgrep -f "oob.sh" > /dev/null; do sleep 20; done
RT_STRESS=2000 bash patches/batch.sh val big16kv
bash patches/batch.sh val m128-v m32b1152-v m32b1792-v m4096n128-v n2048b-v s25600b-v
while pgrep -f "q4.sh|after.sh|more.sh|batch.sh time (m32b|prod|n2048b-hs|r512)" > /dev/null; do sleep 20; done
RUNS="1 2 3 4 5" bash patches/batch.sh time big16kv
RUNS="1 2 3" bash patches/batch.sh time m128-v m32b1152-v m32b1792-v m4096n128-v n2048b-v s25600b-v
