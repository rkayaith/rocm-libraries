#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# checkall.sh TAG SHAPE... (host): strict probe + 20-launch determinism + bitwise-vs-production flag for prod, ours, FlyDSL best and
# tuned FlyDSL on every data recipe (DP_DATA), 4 slots with full rotation, GPU 4. Negative control: DP_NEG=1 rolls the weight
# scales of our kernel (must fail on every non-constant recipe).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/datapower; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-datapower
tag=$1; shift
D=${DP_DATA:-probe,llm,swiglu,uniform,const,zero}
for sh in "$@"; do
  args=$(python3 -c "import json,sys;r={x['shape']:x for x in json.load(open('specs/manifest.json'))}[sys.argv[1]];print('--v prod=plain:prod:0:0 --v',r['ours_spec'],'--flyk fbest='+r['fly_best_config'])" $sh)
  docker exec -e DP_DATA=$D -e RT_SLOTS=4 -e DP_NEG=${DP_NEG:-} $C bash /workspace/patches/in.sh $sh check results/$tag-$sh.json $args > results/$tag-$sh.log 2>&1
  echo "$sh $(grep -a ALL_OK results/$tag-$sh.log) $(grep -a -c "'ok': True" results/$tag-$sh.log) ok-lines; bitwise_prod: $(grep -a "^ours@" results/$tag-$sh.log | grep -o "bitwise_equal_capture': [A-Za-z]*" | tr '\n' ' ')"
done
