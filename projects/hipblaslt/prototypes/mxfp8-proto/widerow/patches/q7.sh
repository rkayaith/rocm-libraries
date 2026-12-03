#!/bin/bash
# q7.sh (host): after q6: checks (GPU 5) of the n2048b compact-scale kernels, compact-scale screening, l128 sustained (ptime) A/B
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
until grep -q Q6DONE results/q6.log; do sleep 20; done
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/qchk.sh 2048_5120_1152 qcs2048 --v w1fc=pc:kernels/e/w1fc.s:198:0x2008 --v c7c=pc:kernels/e/c7c.s:198:0x2008
echo "--v c7=p:kernels/fin/n2048b_c7.s:198:0x2008 --v c7c=pc:kernels/e/c7c.s:198:0x2008 --v w1f=p:kernels/e/w1f.s:198:0x2008 --v w1fc=pc:kernels/e/w1fc.s:198:0x2008" > specs/Cn2048.txt
bash patches/pr.sh Cn2048 2048_5120_1152 fwd specs/Cn2048.txt
TMODE=ptime RT_XROT=1 bash patches/timed.sh PC1 128_6144_25600 --no-real --v c0=p:kernels/g/c0.s:200:0 --v cx3=pc:kernels/g/cx3.s:200:0 --v cx4=pc:kernels/g/cx4.s:200:0 --v cx6=pc:kernels/g/cx6.s:200:0 --v cx1=p:kernels/g/cx1.s:200:0 --flyk fa=t128x128x128_w1x4_nb4_sk1_bd2_nt 2>&1 | grep -E "PTIME|GATE"
echo Q7DONE
