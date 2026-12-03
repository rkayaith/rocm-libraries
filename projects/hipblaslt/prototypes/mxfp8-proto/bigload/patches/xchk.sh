#!/bin/bash
# xchk.sh (inside container, GPU 4): strict + 20x determinism for x_base/x_new of every other shape; bitwise new vs base via out_sha256
cd /workspace; source asmlab/scripts/env.sh >/dev/null 2>&1
while read sh g; do
  IFS=_ read T H1 H2 <<< "$sh"
  ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 RT_CAP=results/cap-$sh/hipbmm RT_XROT=1 bash patches/run.sh check results/chk-x-$sh.json --no-real \
    --v base=p:kernels/x_base_$sh.s:$g:0 --v new=p:kernels/x_new_$sh.s:$g:0 2>&1 | grep -a -E "^(base|new) " | sed "s/^/$sh /" | cut -c1-60,150-260
done <<'L'
16384_1280_8192 256
16384_1280_4096 256
8192_1280_4096 256
2048_6144_25600 200
16384_5120_1792 224
8192_5120_1792 224
8192_2048_5120 160
2048_1280_8192 256
2048_2048_5120 160
16384_6144_25600 256
8192_6144_25600 3200
L
