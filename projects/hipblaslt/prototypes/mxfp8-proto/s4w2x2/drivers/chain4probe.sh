#!/bin/bash
set -euo pipefail
source patches/env.sh
export ASMLAB_T=32 ASMLAB_H1=5120 ASMLAB_H2=1152 RT_BUS=e5 RT_XROT=1 RT_SLOTS=4 RT_REPEAT=1 RT_STRESS=1
cap=results/cap/hipbmm-32_5120_1152
if [[ ! -d $cap/caps ]]; then bash patches/capture.sh "$cap" hipbmm; fi
python patches/rt.py check "$cap" --out results/chain4probe.json --quick --v 'fastn4=plain:/workspace/kernels/fastn4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'ringn4=plain:/workspace/kernels/ringn4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'pn4=p:/workspace/kernels/pn4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'dtvn4=p:/workspace/kernels/dtvn4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'kpn4=p:/workspace/kernels/kpn4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'scalen4=p:/workspace/kernels/scalen4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'scopen4=p:/workspace/kernels/scopen4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0' --v 'outn4=p:/workspace/kernels/outn4-fixed.s:160:0x40010001:block=256,sk=1152/32/5120/32/32/256/0'
