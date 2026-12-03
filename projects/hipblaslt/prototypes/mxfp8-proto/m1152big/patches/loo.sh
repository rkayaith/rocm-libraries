#!/bin/bash
# loo.sh (host, nohup): leave-one-out paired runs at the finals, 3 runs per shape (slot counts auto / 12 / 16)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m1152big
cd $R
V8="--v prod=plain:prod:0:0 --v c8_q=p:kernels/c8_q.s:256:0 --v lo_xcd=p:kernels/a8_qlin.s:256:0 --v lo_s2=p:kernels/a8_qs2.s:256:0 --v lo_sto=p:kernels/l8_sto.s:256:0 --v lo_r3=p:kernels/q8.s:256:0 --v lo_2x2=p:kernels/c8_m2.s:256:0 --flyk fl0=flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x4 --flyk fl1=flydsl_mxfp8_8w_256x256x128_F8_F8_B16_3x4 --flyk fl2=flydsl_bmm_mxfp8_mfma_t128x192x128_w1x4_nb2_sk1_bd1_xcd"
V16="--v prod=plain:prod:0:0 --v c16_q=p:kernels/c16_q.s:256:0 --v lo_xcd=p:kernels/a16_qlin.s:256:0 --v lo_sto=p:kernels/l16_sto.s:256:0 --v lo_late=p:kernels/c16_q1.s:256:0 --v lo_2x2=p:kernels/c16_n3p.s:256:0 --flyk fl0=flydsl_bmm_mxfp8_mfma_t128x192x128_w1x4_nb2_sk1_bd1_xcd --flyk fl1=flydsl_bmm_mxfp8_mfma_t128x192x128_w1x4_nb2_sk1_bd1"
for r in 1 2 3; do
  case $r in 1) sl=;; 2) sl=12;; 3) sl=16;; esac
  RT_SLOTS=$sl RT_XROT=1 bash patches/timed.sh lo$r-8192_5120_1152 8192_5120_1152 $V8 --no-real > results/hlogs/lo$r-8192.log 2>&1
  RT_SLOTS=$sl RT_XROT=1 bash patches/timed.sh lo$r-16384_5120_1152 16384_5120_1152 $V16 --no-real > results/hlogs/lo$r-16384.log 2>&1
done
