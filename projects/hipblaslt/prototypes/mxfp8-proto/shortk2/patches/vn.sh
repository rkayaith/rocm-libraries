#!/bin/bash
# vn.sh MODE TAG VARIANTS... (in the container): check of N=32 K=1280 kernels kernels/n32/m{M}_{v}.s on GPU 6 (check6/neg6)
cd /workspace; mode=$1; tag=$2; shift 2; mkdir -p results/logs
for m in ${MS:-4096 8192}; do
  sh=32_1280_$m; V=""
  if [[ $m == 4096 ]]; then L="256:0x40010001:block=64,sk=4096/32/1280/16/32/256/0"; else L="256:0x40010001:block=128,sk=8192/32/1280/32/32/256/0"; fi
  for v in "$@"; do V="$V --v $v=pc:kernels/n32/m${m}_$v.s:$L"; done
  ( export ASMLAB_T=32 ASMLAB_H1=1280 ASMLAB_H2=$m COV_SHAPE=$sh RT_XROT=1; source asmlab/scripts/env.sh > /dev/null 2>&1
    bash patches/run.sh $mode results/$tag-$sh.json $V --no-real ) > results/logs/$tag-$sh.log 2>&1
  python3 - results/$tag-$sh.json <<'PY'
import json,sys
r=json.load(open(sys.argv[1]))
for k,c in r['check'].items():
    print(sys.argv[1].split('/')[-1], k, c.get('ok'), c.get('deterministic'), c.get('bitwise_equal_capture'), c.get('out_sha256'), 'stress', c.get('stress_mismatches'), 'rel', round(c.get('rel_l2',0),5))
PY
done
