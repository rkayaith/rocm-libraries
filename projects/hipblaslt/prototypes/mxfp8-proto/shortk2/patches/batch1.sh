#!/bin/bash
# batch1.sh (host): first pass, 3 orders per shape
cd "$(dirname "$0")/.."
for r in 1 2 3; do
  for sh in 1_5120_1152 4_5120_1152 1_5120_1792 4_5120_1792 1_1280_4096 4_1280_4096 1_2048_5120 4_2048_5120 1_1280_8192 4_1280_8192; do
    python3 patches/tx.py e$r-$sh $sh $r 2 0 1 2 | grep -E "PASS|DISCARD|FAILED"
  done
  for sh in 32_1280_4096 32_1280_8192; do
    python3 patches/tx.py e$r-$sh $sh $r lb3x 0 lb2 lb3 lb4 x lb3x lb4x | grep -E "PASS|DISCARD|FAILED"
  done
done
