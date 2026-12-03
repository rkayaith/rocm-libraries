#!/bin/bash
# q10.sh (host): after q9: checks (GPU 5) of the n2048b compact-scale builds (two byte registers), then 3 final runs if they pass
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q9DONE results/q9.log; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 2048_5120_1152 qcs2048c --v c7c=pc:kernels/e/c7c.s:198:0x2008 --v w1fc=pc:kernels/e/w1fc.s:198:0x2008 --v w1bfc=pc:kernels/e/w1bfc.s:198:0x2008 --v lo_wide=pc:kernels/e/lo_wide.s:198:0x2008 --v lo_wf=pc:kernels/e/lo_wf.s:198:0x2008 | tee results/q10chk.txt
if grep -q "w1bfc {'ok': True" results/q10chk.txt; then
  for o in fwd rev shuf; do bash patches/pr.sh IN-$o 2048_5120_1152 $o specs/finN2048c.txt; done
fi
echo Q10DONE
