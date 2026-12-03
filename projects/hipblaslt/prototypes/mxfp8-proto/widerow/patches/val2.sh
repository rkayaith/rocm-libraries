#!/bin/bash
# val2.sh (container): validation of the rows added after val.sh (wide-row chain at M=1792 N=2048 K=5120) on dev GPU 7:
# strict probe on every slot, 20x determinism, bitwise vs production, 300-launch bitwise stress; rolled-scale negative control.
cd /workspace; S=2048_5120_1792; IFS=_ read T H1 H2 <<< "$S"; export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
source asmlab/scripts/env.sh > /dev/null 2>&1
V="--v r2a=pc:kernels/r2a.s:224:0 --v r2g=pc:kernels/r2g.s:224:0 --v lo5_w=pc:kernels/lo5_w.s:224:0 --v lo5_nt=pc:kernels/lo5_nt.s:224:0 --v lo5_sp0=pc:kernels/lo5_sp0.s:224:0 --v lo5_tl=pc:kernels/lo5_tl.s:224:0 --v lo5_cs=p:kernels/lo5_cs.s:224:0"
HIP_VISIBLE_DEVICES=1 RT_XROT=1 RT_STRESS=300 python3 patches/rt.py check results/cap/hipbmm-$S --out results/val2-2048.json --no-real $V 2>&1 | grep -a -E "^[a-z0-9_]+ (\{|stress)" | cut -c1-230
HIP_VISIBLE_DEVICES=1 RT_XROT=1 python3 patches/rt.py check results/cap/hipbmm-$S --out results/neg2-2048.json --negative --no-real $V 2>&1 | grep -a -E "^[a-z0-9_]+ \{" | cut -c1-120
