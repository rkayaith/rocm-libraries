#!/bin/bash
# q2: thread traces n512c final (hz) and FlyDSL nb9, both bindings, dispatch 10
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
S=512_5120_1152
for b in x s; do
  bash patches/att.sh a-n512-$b $b $S 10 --v base=p:kernels/hz/n512c-c6-asr.s:198:0x80006
  ATT_RE=nb9 bash patches/att.sh a-f9-$b $b $S 10 --flyk f9=flydsl_bmm_mxfp8_mfma_t48x64x256_w1x4_nb9_sk1_bd2_xcd
done
