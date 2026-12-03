#!/bin/bash
# val.sh (container): full validation of the chain rows on dev GPU 7: strict + 20x determinism + bitwise vs production +
# 300-launch stress over the rotating slots; negative controls (rolled weight scales via rt.py --negative; NEG=1 builds).
cd /workspace
for sh in 512 2048; do S=${sh}_1280_4096; IFS=_ read T H1 H2 <<< "$S"; export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
  source asmlab/scripts/env.sh > /dev/null 2>&1
  HIP_VISIBLE_DEVICES=1 RT_XROT=1 RT_STRESS=300 python3 patches/rt.py check results/cap/hipbmm-$S --out results/val-$sh.json --no-real $(cat specs/chain-$sh.v) 2>&1 | grep -a -E "^[a-z0-9_]+ (\{|stress)"
  HIP_VISIBLE_DEVICES=1 RT_XROT=1 python3 patches/rt.py check results/cap/hipbmm-$S --out results/neg-$sh.json --negative $(cat specs/chain-$sh.v) 2>&1 | grep -a -E "^[a-z0-9_]+ \{" | cut -c1-160
  n=$([[ $sh == 512 ]] && echo n6 || echo m7); d=$([[ $sh == 512 ]] && echo c512 || echo c2048)
  HIP_VISIBLE_DEVICES=1 RT_XROT=1 python3 patches/rt.py check results/cap/hipbmm-$S --out results/negb-$sh.json --no-real --v neg_$n=p:kernels/$d/neg_$n.s:256:0 2>&1 | grep -a -E "^[a-z0-9_]+ \{" | cut -c1-160
done
