#!/bin/bash
# q12.sh (host): after q11: l128 chain without tail-overlap: checks (GPU 5), 3 sustained (ptime) runs and 3 graph-timer runs
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q11DONE results/survey2.log 2>/dev/null; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 128_6144_25600 qe128 $(cat specs/e128.txt)
for r in 1 2 3; do
  TMODE=ptime RT_XROT=1 bash patches/timed.sh PE$r 128_6144_25600 --no-real $(cat specs/finC2.txt) --flyk fa=t128x128x128_w1x4_nb4_sk1_bd2_nt 2>&1 | grep -E "PTIME|GATE"
done
for o in fwd rev shuf; do bash patches/pr.sh FE-$o 128_6144_25600 $o specs/finC2.txt; done
echo Q12DONE
