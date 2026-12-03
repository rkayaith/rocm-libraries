#!/bin/bash
# scr.sh TAG SHAPE SPECFILE [rt.py args] (host side): gated paired screening run on GPU 6: prod + SPECFILE variants + FlyDSL tuned call
# + the best FlyDSL configs of the shape (FLYK, default per shape). Results in results/TAG.json, gate in results/idle/TAG-gate.txt.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m4096mid
tag=$1; sh=$2; sf=$3; shift 3
case $sh in
  512_1280_4096) F=${FLYK:---flyk fb=t128x64x128_w1x4_nb6_sk1_bd3} ;;
  2048_1280_4096) F=${FLYK:---flyk fb=t128x256x128_w1x4_nb3_sk1_bd2} ;;
esac
RT_XROT=1 bash $R/patches/timed.sh $tag $sh --v prod=plain:prod:0:0 $(cat $R/$sf) $F "$@" 2>&1 | grep -E '^\{|GATE|^idle|rror|fault|^PTIME'
