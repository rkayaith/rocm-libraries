#!/bin/bash
# q9.sh (host): checks (GPU 5) of the fixed n2048b compact-scale builds and the l128 chain kernels; n2048b final runs with
# compact scales; m1792n512 nt weights; l128 sustained (ptime) chain x3
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 2048_5120_1152 qcs2048b --v c7c=pc:kernels/e/c7c.s:198:0x2008 --v w1fc=pc:kernels/e/w1fc.s:198:0x2008 --v w1bfc=pc:kernels/e/w1bfc.s:198:0x2008 --v lo_wide=pc:kernels/e/lo_wide.s:198:0x2008 --v lo_wf=pc:kernels/e/lo_wf.s:198:0x2008
dx bash patches/qchk.sh 128_6144_25600 qd128 $(cat specs/d128.txt)
for o in fwd rev shuf; do
  bash patches/pr.sh HN-$o 2048_5120_1152 $o specs/finN2048c.txt
  bash patches/pr.sh HM-$o 512_5120_1792 $o specs/finM1792.txt
done
for r in 1 2 3; do
  TMODE=ptime RT_XROT=1 bash patches/timed.sh PD$r 128_6144_25600 --no-real --v c0=p:kernels/g/c0.s:200:0 $(cat specs/d128.txt) --v cx4=pc:kernels/g/cx4.s:200:0 --flyk fa=t128x128x128_w1x4_nb4_sk1_bd2_nt 2>&1 | grep -E "PTIME|GATE"
done
echo Q9DONE
