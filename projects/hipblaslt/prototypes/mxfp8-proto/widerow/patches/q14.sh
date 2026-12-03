#!/bin/bash
# q14.sh (host): after q13: check (GPU 5) of l128 e5, then 3 sustained (ptime) runs of the l128 2x2 (wide rows x weight-refill spread) on compact scales
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q13DONE results/q13.log; do sleep 20; done
docker exec -w /workspace $C bash patches/qchk.sh 128_6144_25600 qe5 --v e5=pc:kernels/g/e5.s:200:0
for r in 1 2 3; do
  TMODE=ptime RT_XROT=1 bash patches/timed.sh PF$r 128_6144_25600 --no-real --v c0=p:kernels/g/c0.s:200:0 --v e2=pc:kernels/g/e2.s:200:0 --v e3=pc:kernels/g/e3.s:200:0 --v e4=pc:kernels/g/e4.s:200:0 --v e5=pc:kernels/g/e5.s:200:0 --flyk fa=t128x128x128_w1x4_nb4_sk1_bd2_nt 2>&1 | grep -E "PTIME|GATE"
done
echo Q14DONE
