#!/bin/bash
# oob.sh (host side, GPU 5: fault tests never on the shared GPU): out-of-bounds read sweep. For every listed kernel: (1) guard test, all four roles at
# pad 0 (guard.sh); on a fault, each role alone; (2) the per-slot rotation test at 48 slots (rt.py once, RT_XROT=1,
# RT_SLOTS=48, 96 launches). Results: results/hlogs/oob.log
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m1792n128; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n128
slot48() { local sh=$1 tag=$2; shift 2; IFS=_ read T H1 H2 <<< "$sh"
  local o=$(docker exec -e RT_XROT=1 -e RT_SLOTS=48 -w /workspace $C bash -c "export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 RT_BUS=e8; source asmlab/scripts/env.sh >/dev/null 2>&1; HIP_VISIBLE_DEVICES=${GUARD_HIP:-0} timeout 900 python3 patches/rt.py once results/cap/hipbmm-$sh --out results/guard/s48-$tag.json --no-real --iters 96 $* 2>&1")
  echo "SLOT48 $tag fault=$(echo "$o" | grep -c 'Memory access fault') once=$(echo "$o" | grep -c '^once')"; }
while read tag sh spec; do
  [[ -z $tag || $tag == \#* ]] && continue
  r=$(bash patches/guard.sh $sh X,SX,W,SW 0 all-$tag --v $tag=$spec 2>&1 | grep GUARDRUN); echo "$r"
  if [[ $r == *fault=1* ]]; then for ro in X SX W SW; do bash patches/guard.sh $sh $ro 0 $ro-$tag --v $tag=$spec 2>&1 | grep GUARDRUN | cut -c1-120; done; fi
  slot48 $sh $tag --v $tag=$spec
done < ${1:-specs/oob.txt}
