#!/bin/bash
# more.sh: second timing pass (after batch time and batch time2): n512 full rotation without route512 (n512x; route512
# r6-asr faults with per-slot activations), then runs 4-5 for every spec.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
while pgrep -f "batch.sh time (m32b|prod)" > /dev/null; do sleep 20; done
cp -n results/chk-n512.json results/chk-n512x.json
MODES=x RUNS="1 2 3 4 5" bash patches/batch.sh time n512x
MODES=s RUNS="4 5" bash patches/batch.sh time n512
RUNS="4 5" bash patches/batch.sh time m32b1152 m32b1792 m128 s25600b n2048b s4096b s5120 m4096n128 l512 skinny-m1152n1 skinny-m1152n4 l128 m1792n512 big16k skinny-m4096n1 skinny-m4096n4 prod1152n32 prod1152n128 prod25600n128 prod25600n512 prod5120n16384
