#!/bin/bash
# diag1.sh (host): mid-loop store diagnostic, no-rotation (weights resident in L2/MALL) runs, timestamps of the finals.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m4096mid; cd $R
RT_XROT=1 bash patches/timed.sh d1-2048 2048_1280_4096 --no-real --v prod=plain:prod:0:0 --v m7=p:kernels/c2048/m7.s:256:0 --v dgb_midst=p:kernels/c2048/dgb_midst.s:256:0 --v dgb_nost=p:kernels/c2048/dgb_nost.s:256:0 --flyk fb=t128x256x128_w1x4_nb3_sk1_bd2 | grep -E '^\{|GATE'
for sh in 512 2048; do f=$([[ $sh == 512 ]] && echo c512/n6 || echo c2048/m7); fk=$([[ $sh == 512 ]] && echo t128x64x128_w1x4_nb5_sk1_bd3 || echo t128x256x128_w1x4_nb3_sk1_bd2)
  RT_SLOTS=1 RT_XROT= bash patches/timed.sh d2-$sh ${sh}_1280_4096 --no-real --v prod=plain:prod:0:0 --v fin=p:kernels/$f.s:256:0 --flyk fb=$fk | grep -E '^\{|GATE'
  RT_XROT=1 bash patches/timed.sh d3-$sh ${sh}_1280_4096 --no-real --v prod=plain:prod:0:0 --v fin=p:kernels/$f.s:256:0 --flyk fb=$fk | grep -E '^\{|GATE'
done
TMODE=tstamp RT_TS=16:128:16:256 RT_XROT=1 bash patches/timed.sh ts3-2048 2048_1280_4096 --no-real $(cat specs/ts3-2048.v) | grep -E 'TSTAMP|GATE' | cut -c1-520
TMODE=tstamp RT_TS=8:64:32:128 RT_XROT=1 bash patches/timed.sh ts3-512 512_1280_4096 --no-real $(cat specs/ts3-512.v) | grep -E 'TSTAMP|GATE' | cut -c1-520
