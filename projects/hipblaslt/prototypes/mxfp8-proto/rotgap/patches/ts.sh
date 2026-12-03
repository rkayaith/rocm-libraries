#!/bin/bash
# ts.sh TAG BIND SHAPE RT-ARGS... (host side): rt.py tstamp (graph of back-to-back launches) on GPU 5, BIND x|s, RT_TSK=1
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap
tag=$1; bind=$2; sh=$3; shift 3
IFS=_ read T H1 H2 <<< "$sh"
if [[ $bind == x ]]; then XE="-e RT_XROT=1"; else XE="-e RT_SLOTS=72"; fi
docker exec -w /workspace $XE -e RT_TSK=1 -e ASMLAB_T=$T -e ASMLAB_H1=$H1 -e ASMLAB_H2=$H2 -e COV_SHAPE=$sh $C bash -c "
  source asmlab/scripts/env.sh > /dev/null 2>&1; mkdir -p results/ts
  HIP_VISIBLE_DEVICES=0 python3 patches/rt.py tstamp results/cap/hipbmm-$sh --out results/ts/$tag.json --iters ${TS_ITERS:-100} --no-real $* 2>&1 | grep -a TSTAMP"
