#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# hist.sh TAG SHAPE KIND NUMS (host): power-history test of the graph timer. Two copies (a, b) of one kernel on the probe recipe,
# each placed directly after a low-power (zero data) or a high-power (uniform data) launch window of the same kernel:
# order Z, a, U, b, Z2 -> forward passes: a after zero, b after uniform; reverse passes: b after zero (Z2), a after uniform.
# KIND ours | fly (FlyDSL best config). NUMS = comma list of timer samples per window (30 = the standard timer), one process.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/datapower; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-datapower
tag=$1; sh=$2; kind=$3; nums=${4:-30}
read slots spec fb <<< $(python3 -c "import json,sys;r={x['shape']:x for x in json.load(open('specs/manifest.json'))}[sys.argv[1]];print(r['slots'],r['ours_spec'].split('=',1)[1],r['fly_best_config'])" $sh)
if [[ $kind == ours ]]; then V="--v a=$spec --v b=$spec --no-real"; else V="--flyk a=$fb --flyk b=$fb --no-real"; fi
for i in 1 2 3 4 5 6; do
  b=$(cat /sys/bus/pci/devices/0000:88:00.0/gpu_busy_percent); v=$(cat /sys/bus/pci/devices/0000:88:00.0/mem_info_vram_used)
  [[ $b == 0 && $v -lt 400000000 ]] && break; sleep 20
done
amd-smi process -g 4 --json > results/idle/$tag-before.json 2>/dev/null
docker exec -e DP_DATA=zero,probe,uniform -e RT_SLOTS=$slots -e RT_PASSES=4 -e DP_NUMS=$nums -e DP_ORDER=a@zero,a@probe,a@uniform,b@probe,b@zero $C \
  bash /workspace/patches/in.sh $sh time results/$tag.json $V > results/$tag.log 2>&1
amd-smi process -g 4 --json > results/idle/$tag-after.json 2>/dev/null
python3 patches/histsum.py hist results/$tag.json
