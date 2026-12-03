#!/bin/bash
# batch9.sh (host): rocprofv3 ATT (one dispatch, full rotation) of the finals with the largest residuals and of the FlyDSL best
cd "$(dirname "$0")/.."
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2
bash patches/waitidle.sh
docker exec -w /workspace $C bash patches/att.sh m1792n4 4_5120_1792 skinny_rs2 3 --v fin=plc:kernels/d/m1792_n4_3r.s:256:0:relayout=2,block=64,p32=40/256 --no-real
docker exec -w /workspace $C bash patches/att.sh m1792n4lds 4_5120_1792 skinny_rs2 3 --v fin=plc:kernels/d/m1792_n4_3.s:256:0:relayout=2,block=64,p32=40/256 --no-real
docker exec -w /workspace $C bash patches/att.sh n32m8192 32_1280_8192 Cijk 3 --v fin=pc:kernels/n32/m8192_p2c.s:256:0x40010001:block=128,sk=8192/32/1280/32/32/256/0 --no-real
docker exec -w /workspace $C bash patches/att.sh fly8192 32_1280_8192 bmm 3 --no-real --flyk fb=flydsl_bmm_mxfp8_mfma_t32x32x128_w1x2_nb9_sk1_nt_sps
docker exec -w /workspace $C bash patches/att.sh fly1792n4 4_5120_1792 bmm 3 --no-real --flyk fb=flydsl_bmm_mxfp8_mfma_t16x16x512_w1x1_nb8_sk1_bd3_nt_sps
