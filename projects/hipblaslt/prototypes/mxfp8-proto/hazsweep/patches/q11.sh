#!/bin/bash
# q11.sh: characterize the timer position effect (M=1152 N=2048 K=5120, full rotation, 3 paired runs each, GPU 5).
#  a: no hipbmm variant at all              order o0, o4, h0, flydsl
#  b: FlyDSL directly after hipbmm          order prod, flydsl, o0, o4, h0
#  c: reference                             order prod, o0, o4, h0, flydsl
#  p: sustained power / clock per variant (ptime) for prod, o0, h0, flydsl
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
while pgrep -f "^bash patches/(q9.sh|q10.sh)" > /dev/null; do sleep 20; done
cp -n results/chk-pad-n2048b.json results/chk-adj-n2048b.json
for r in 1 2 3; do
  NOPROD=1 bash patches/hz.sh timex adj-n2048b adja$r-n2048b > results/hlogs/adja$r.log 2>&1
  RT_ORDER=prod,flydsl,o0,o4,h0 bash patches/hz.sh timex adj-n2048b adjb$r-n2048b > results/hlogs/adjb$r.log 2>&1
  bash patches/hz.sh timex adj-n2048b adjc$r-n2048b > results/hlogs/adjc$r.log 2>&1
  for t in a b c; do echo "$(date -u +%T) adj$t$r $(grep -a '^{' results/hlogs/adj$t$r.log | tail -1) $(grep GATE results/hlogs/adj$t$r.log)"; done
done
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-hazsweep
V="--v prod=plain:prod:0:0 $(docker exec -w /workspace $C python3 patches/dedupe.py specs/adj-n2048b.txt)"
for i in 1 2 3 4 5 6; do bash patches/idle.sh adjp-before && break; sleep 20; done
docker exec -e RT_XROT=1 -e RT_PT_SEC=4 $C bash /workspace/patches/in.sh 2048_5120_1152 time results/adjp-n2048b.json $V --num 1 2>&1 | head -0
docker exec -e RT_XROT=1 -e RT_PT_SEC=4 $C bash -c "cd /workspace; export ASMLAB_T=2048 ASMLAB_H1=5120 ASMLAB_H2=1152 COV_SHAPE=2048_5120_1152 RT_BUS=98; source asmlab/scripts/env.sh >/dev/null 2>&1; HIP_VISIBLE_DEVICES=0 python3 patches/rt.py ptime results/cap/hipbmm-2048_5120_1152 --out results/adjp-n2048b.json $V 2>&1 | grep PTIME"
