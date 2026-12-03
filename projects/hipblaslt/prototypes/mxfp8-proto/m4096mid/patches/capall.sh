#!/bin/bash
# capall.sh (inside the container): production hipb_mm captures of all 48 epic shapes on the dev GPU -> results/cap/hipbmm-T_H1_H2
cd /workspace; mkdir -p results/logs
for T in ${TS:-1 4 32 128 512 2048 8192 16384}; do for p in 5120_1152 5120_1792 1280_4096 2048_5120 1280_8192 6144_25600; do
  sh=${T}_$p; IFS=_ read t H1 H2 <<< "$sh"; d=results/cap/hipbmm-$sh
  [[ -f $d/caps/*/meta.json || -n $(ls $d/caps/*/meta.json 2>/dev/null) ]] && continue
  rm -rf $d
  ( export ASMLAB_RE='^Cijk_|^gemm_' HIP_VISIBLE_DEVICES=1 ASMLAB_T=$t ASMLAB_H1=$H1 ASMLAB_H2=$H2; source asmlab/scripts/env.sh >/dev/null 2>&1
    timeout 1200 bash asmlab/scripts/capture.sh /workspace/$d hipbmm -- --data probe > results/logs/capture-$sh.log 2>&1 ) || echo "capfail $sh"
  echo "$sh $(grep -o '"name": "[^"]*"\|"grid": \[[0-9, ]*\]\|"block": \[[0-9, ]*\]' $d/caps/*/meta.json 2>/dev/null | tr '\n' ' ' | cut -c1-260)"
done; done
