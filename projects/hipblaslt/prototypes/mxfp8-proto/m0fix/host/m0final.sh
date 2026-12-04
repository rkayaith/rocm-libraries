#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m0fix
while pgrep -f "paired.py ../m0fix" >/dev/null; do sleep 5; done
python3 - <<'P'
s=open('m0tsall.sh').read().replace('--mode $mode $g --out','--mode $mode $g --iters 84 --out').replace('until grep -q ALLDONE all.log; do sleep 30; done','').replace('tsbatches.txt','tsbatches3.txt').replace('TSDONE','TS4DONE')
open('m0tsall4.sh','w').write(s)
P
for s in s4096b s5120 m4096n128; do mkdir -p ../$s/m0fix/results/ts/iters8; mv ../$s/m0fix/results/ts/*.json ../$s/m0fix/results/ts/iters8/ 2>/dev/null; done
bash m0tsall4.sh
bash m0diag3.sh
echo FINALDONE
