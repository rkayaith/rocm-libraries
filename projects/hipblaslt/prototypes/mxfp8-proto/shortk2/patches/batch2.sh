#!/bin/bash
# batch2.sh (host): M=1152 / M=1792 geometry sweep (validated kernels only), plus rpre (_3) on all decode shapes
cd "$(dirname "$0")/.."
python3 patches/tx.py g1-1_5120_1152 1_5120_1152 1 1 1 3 ga gb gc gd ge gf gg | grep -E "PASS|DISCARD|FAILED"
python3 patches/tx.py g1-1_5120_1792 1_5120_1792 1 1 1 3 ga gb gc gd ge gf gg | grep -E "PASS|DISCARD|FAILED"
python3 patches/tx.py g1-4_5120_1152 4_5120_1152 1 1 1 3 ge gf | grep -E "PASS|DISCARD|FAILED"
python3 patches/tx.py g1-4_5120_1792 4_5120_1792 1 1 1 3 ga gb gc ge gf | grep -E "PASS|DISCARD|FAILED"
for r in 1 2 3; do for sh in 1_1280_4096 4_1280_4096 1_2048_5120 4_2048_5120 1_1280_8192 4_1280_8192; do
  python3 patches/tx.py r$r-$sh $sh $r 3 1 2 3 | grep -E "PASS|DISCARD|FAILED"; done; done
