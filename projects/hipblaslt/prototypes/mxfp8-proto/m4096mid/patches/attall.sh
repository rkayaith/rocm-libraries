#!/bin/bash
# attall.sh (container): thread traces (GPU 6) of the finals and FlyDSL's best configs, both shapes.
cd /workspace
bash patches/att.sh fin512 512_1280_4096 3 --no-real --v n6=p:kernels/c512/n6.s:256:0
ATT_RE=bmm bash patches/att.sh fly512 512_1280_4096 3 --no-real --flyk fb=t128x64x128_w1x4_nb5_sk1_bd3
bash patches/att.sh fin2048 2048_1280_4096 3 --no-real --v m7=p:kernels/c2048/m7.s:256:0
ATT_RE=bmm bash patches/att.sh fly2048 2048_1280_4096 3 --no-real --flyk fb=t128x256x128_w1x4_nb3_sk1_bd2
