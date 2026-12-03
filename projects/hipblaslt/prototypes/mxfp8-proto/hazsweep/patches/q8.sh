#!/bin/bash
# q8.sh: variant-order diagnostic (is the fast "original" an adjacency effect of the paired timer?), after q7 (GPU 5).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
while pgrep -f "^bash patches/(q7.sh|oobsize.sh|oob.sh)" > /dev/null; do sleep 20; done
for s in ord-n2048b ord-s25600b; do cp -n results/chk-pad-${s#ord-}.json results/chk-$s.json; done
MODES=x RUNS="1 2 3" bash patches/batch.sh time ord-n2048b ord-s25600b
