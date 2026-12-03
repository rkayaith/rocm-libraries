#!/bin/bash
# timed.sh TAG RT-ARGS...  (host side) idle record before/after GPU 3 timing; result results/TAG.json
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/route512
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-route512
tag=$1
shift
bash $R/patches/idle.sh $tag-before
docker exec $C bash /workspace/patches/in.sh time results/$tag.json "$@"
bash $R/patches/idle.sh $tag-after
