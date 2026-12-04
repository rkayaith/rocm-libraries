#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# hp.sh TAG SHAPE NUMS [DATA] (host): the "variant after production" timer artifact. Order prod, a, b, c (copies of our kernel,
# same data): forward passes a directly after production, reverse passes a after b. Control b: after a (forward), after c
# (reverse). Artifact = (a_fwd - a_rev) - (b_fwd - b_rev), per window length in NUMS.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/datapower; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-datapower
tag=$1; sh=$2; nums=$3; d=${4:-probe}
read slots spec <<< $(python3 -c "import json,sys;r={x['shape']:x for x in json.load(open('specs/manifest.json'))}[sys.argv[1]];print(r['slots'],r['ours_spec'].split('=',1)[1])" $sh)
for i in 1 2 3 4 5 6; do
  b=$(cat /sys/bus/pci/devices/0000:88:00.0/gpu_busy_percent); v=$(cat /sys/bus/pci/devices/0000:88:00.0/mem_info_vram_used)
  [[ $b == 0 && $v -lt 400000000 ]] && break; sleep 20
done
amd-smi process -g 4 --json > results/idle/$tag-before.json 2>/dev/null
docker exec -e DP_DATA=$d -e RT_SLOTS=$slots -e RT_PASSES=4 -e DP_NUMS=$nums -e DP_ALLOW_PROD_ADJ=1 -e DP_ORDER=prod@$d,a@$d,b@$d,c@$d $C \
  bash /workspace/patches/in.sh $sh time results/$tag.json --v prod=plain:prod:0:0 --v a=$spec --v b=$spec --v c=$spec --no-real > results/$tag.log 2>&1
amd-smi process -g 4 --json > results/idle/$tag-after.json 2>/dev/null
python3 patches/histsum.py hp results/$tag.json $d
