#!/bin/bash
# q10.sh: after q9: sacrificial-first re-time of n512 (shared, with route512) and the route512 fix specs.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
while pgrep -f "^bash patches/q9.sh" > /dev/null; do sleep 20; done
for s in n512 r512fix r512fixx; do cp -n results/chk-$s.json results/chk-z-$s.json 2>/dev/null; done
MODES=s RUNS="1 2 3" bash patches/batch.sh time z-n512 z-r512fix
MODES=x RUNS="1 2 3" bash patches/batch.sh time z-r512fixx
