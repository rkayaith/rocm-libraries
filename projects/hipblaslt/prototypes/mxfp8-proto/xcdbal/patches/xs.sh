#!/bin/bash
# xs.sh TAG SHAPE KERNEL GRID [SLOTS] (host): gated xstamp of a TS kernel, per-launch summary
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/xcdbal; cd $R
t=$1; s=$2; k=$3; g=$4; n=${5:-3}; it=$(( n < 9 ? 9 : n ))
SHAPE=$s bash patches/gated.sh $t "RT_XROT=1 RT_SLOTS=$n RT_PT_SEC=${SEC:-6} bash patches/run.sh xstamp results/$t.json --iters $it --v ts=p:$k:$g:0 > results/logs/$t.log 2>&1" | grep GATE
grep -a XSTAMP results/logs/$t.log | python3 -c "
import sys,json
for l in sys.stdin:
    d=json.loads(l.split(' ',2)[2]); print('us/launch', round(1e6/d['launches_per_s'],1))
    for r in d['per_launch']: print('mhz', r[1], 'xcc_end', r[3], 'span', r[4], 'wg_end', {k: round(v,1) for k,v in r[5].items()}, 'tiles', r[6], 'steals', r[7])
"
