#!/bin/bash
cd /workspace
PMC_RE="Cijk_|bmm" bash patches/pmc.sh lomap2048 2048_1280_4096 --no-real --v lo_map=p:kernels/c2048/lo_map.s:256:0 > /dev/null 2>&1
PMC_RE="Cijk_|bmm" bash patches/pmc.sh fly2048 2048_1280_4096 --no-real --flyk fb=t128x256x128_w1x4_nb3_sk1_bd2 > /dev/null 2>&1
