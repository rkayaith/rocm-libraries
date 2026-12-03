#!/bin/bash
# q11.sh (host): after q10: UTCL1 / TCP / SQ counters of the new kernels (GPU 5)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
until grep -q Q10DONE results/q10.log; do sleep 20; done
docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow bash patches/survey.sh lists/survey2.txt > results/survey2.log 2>&1
echo Q11DONE >> results/survey2.log
