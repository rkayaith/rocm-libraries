#!/bin/bash
# vb.sh MODE TAG VARIANTS... (in the container): check (strict + 20x det [+ RT_STRESS]) of chain variants of every decode
# shape on GPU 6 (check6/neg6). VARIANTS: suffixes 0 1 2 ... of kernels/d/m{M}_n{N}_{v}.s (layout plain for 0, plc else).
# Full log in results/logs/TAG-SHAPE.log
cd /workspace; mode=$1; tag=$2; shift 2
declare -A G=([1152]=256 [1792]=256 [4096]=512 [5120]=640 [8192]=1024)
declare -A KK=([1152]=5120 [1792]=5120 [4096]=1280 [5120]=2048 [8192]=1280)
mkdir -p results/logs
for m in ${MS:-1152 1792 4096 5120 8192}; do for n in ${NS:-1 4}; do
  sh=${n}_${KK[$m]}_$m; V=""
  for v in "$@"; do lay=plc; [[ $v == 0 || $v == *p ]] && lay=plain; f=kernels/d/m${m}_n${n}_$v; [[ -f $f.s ]] || continue
    g=${G[$m]}; [[ -f $f.grid ]] && g=$(cat $f.grid)
    V="$V --v v$v=$lay:$f.s:$g:0:relayout=2,block=64,p32=40/$g"; done
  IFS=_ read T H1 H2 <<< "$sh"
  ( export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 COV_SHAPE=$sh RT_XROT=1; source asmlab/scripts/env.sh > /dev/null 2>&1
    bash patches/run.sh $mode results/$tag-$sh.json $V --no-real ) > results/logs/$tag-$sh.log 2>&1
  python3 - results/$tag-$sh.json <<'PY'
import json,sys
r=json.load(open(sys.argv[1]))
for k,c in r['check'].items():
    print(sys.argv[1].split('/')[-1], k, c.get('ok'), c.get('deterministic'), c.get('bitwise_equal_capture'), c.get('out_sha256'), 'stress', c.get('stress_mismatches'), 'rel', round(c.get('rel_l2',0),5))
PY
done; done
