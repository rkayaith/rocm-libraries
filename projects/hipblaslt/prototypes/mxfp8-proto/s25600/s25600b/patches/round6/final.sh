#!/bin/bash
# final.sh N: N processes of the full MI350X chain (paired, one process each) on the timing GPU (logical 0 = physical GPU 5).
# All hipBLASLt rows replay the prodb capture (default hipb_mm launch, probe data with 32x32-block-constant weight scales, ASMLAB_WROWS=32)
# so the compact-scale row can share its logical inputs; FlyDSL (@shw) reads the same preshuffled W / compact SW slots as the @pc rows.
cd /workspace; source asmlab/scripts/env.sh
export ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_LIB=/opt/rocm ASMLAB_WROWS=32
R=/workspace/results/cap; K=/workspace/k; C=$R/prodb
for i in $(seq 1 ${1:-3}); do
  amd-smi monitor -g 0 -u -v 2>/dev/null | tail -1 > results/final2-idle-$i.txt
  HIP_VISIBLE_DEVICES=0 python3 patches/pair.py time prod=$C tuned=$C:$K/gen-pgr2.s ring3=$C:$K/r3.s \
    pre=$C:$K/r3p.s@p dtv3=$C:$K/d3.s@p lean=$C:$K/d3-l.s@p cs=$C:$K/d3c-l.s@pc dec=$C:$K/d3cds-l.s@pc fly=$R/fly@shw \
    --slots 8 --passes 10 --out results/final2-$i.json 2>&1 | grep " us "
done
