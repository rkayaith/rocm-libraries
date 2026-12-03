#!/bin/bash
# timed.sh TAG RT-ARGS...  (host side) idle record before/after GPU 6 timing; result results/TAG.json
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/n2048b
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-n2048b
tag=$1; shift
bash $R/p8/idle.sh $tag-before
docker exec $C bash /workspace/p8/in.sh time results/$tag.json "$@" | grep -a -E "^\{|^telemetry|^slots|fault|Error|ok.: False|flydsl"
sleep 4; bash $R/p8/idle.sh $tag-after
