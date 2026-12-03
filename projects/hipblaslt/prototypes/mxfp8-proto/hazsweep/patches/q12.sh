#!/bin/bash
# q12.sh: reversed-order re-time (zz first, then fixed before original) full rotation, 3 runs, to pair with the z- runs
# (AB/BA design cancels the position gradient of the paired timer).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
while pgrep -f "^bash patches/(q9.sh|q10.sh|q11.sh)" > /dev/null; do sleep 20; done
for s in s25600b n2048b l512 m4096n128 n512x; do cp -n results/chk-z-$s.json results/chk-zr-$s.json 2>/dev/null; done
MODES=x RUNS="1 2 3" bash patches/batch.sh time zr-s25600b zr-n2048b zr-l512 zr-m4096n128 zr-n512x
