#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# pt.sh TAG SHAPE RECIPES [XMODE] (host): sustained per-variant replay (dp.py ptime: RT_PT_SEC s per variant, forward then
# reverse order) of ours, FlyDSL best and tuned FlyDSL on every recipe; power/clock/energy per call. No production variant.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/datapower; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-datapower
tag=$1; sh=$2; rec=$3; xm=${4:-full}
args=$(python3 -c "import json,sys;r={x['shape']:x for x in json.load(open('specs/manifest.json'))}[sys.argv[1]];print(r['slots'],r['ours_spec'],'--flyk fbest='+r['fly_best_config'])" $sh)
set -- $args; slots=$1; shift
for i in 1 2 3 4 5 6; do
  b=$(cat /sys/bus/pci/devices/0000:88:00.0/gpu_busy_percent); v=$(cat /sys/bus/pci/devices/0000:88:00.0/mem_info_vram_used)
  [[ $b == 0 && $v -lt 400000000 ]] && break; sleep 20
done
amd-smi process -g 4 --json > results/idle/$tag-$sh-before.json 2>/dev/null
docker exec -e DP_DATA=$rec -e RT_SLOTS=$slots -e DP_XMODE=$xm -e RT_PT_SEC=${RT_PT_SEC:-3} $C bash /workspace/patches/in.sh $sh ptime results/$tag-$sh.json --v "$@" > results/$tag-$sh.log 2>&1
amd-smi process -g 4 --json > results/idle/$tag-$sh-after.json 2>/dev/null
echo "== $tag $sh"
python3 patches/ptsum.py results/$tag-$sh.log
