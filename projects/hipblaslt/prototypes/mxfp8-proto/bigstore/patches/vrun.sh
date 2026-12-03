#!/bin/bash
# vrun.sh TAG SLOTS RT-ARGS... (host side): gated paired timing (rt.py time) with RT_SLOTS weight slots on GPU 4, then tsum.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/bigstore
tag=$1; slots=$2; shift 2
bash $R/patches/gated.sh $tag "RT_XROT=${RT_XROT:-} RT_SLOTS=$slots bash patches/run.sh time results/$tag.json $* > results/logs/$tag.log 2>&1" | grep -E "idle|GATE"
cd $R && python3 patches/tsum.py $tag
