#!/bin/bash
set -euo pipefail
source patches/env.sh
export ASMLAB_T=32 ASMLAB_H1=5120 ASMLAB_H2=1152 RT_BUS=e5 RT_XROT=1 RT_SLOTS=4 RT_REPEAT=1 RT_STRESS=1
cap=results/cap/hipbmm-32_5120_1152
if [[ ! -d $cap/caps ]]; then bash patches/capture.sh "$cap" hipbmm; fi
python patches/rt.py dump "$cap" --out results/dump4.json --quick --v 'reduce=plain:/workspace/kernels/reduce4-fixed.s:144:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'early=plain:/workspace/kernels/early4-fixed.s:144:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'port=p:/workspace/kernels/port4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0'

python patches/rt.py dump "$cap" --out results/dump4.json --v 'base=plain:/workspace/kernels/generated/m1152n32k5120/kernel.s:144:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'prod=plain:prod:0:0'
