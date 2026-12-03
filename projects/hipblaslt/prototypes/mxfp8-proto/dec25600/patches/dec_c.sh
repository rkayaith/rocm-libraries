#!/bin/bash
# dec_c.sh MODE(check|neg) TAG SHAPE spec... : validation on dev GPU 7 (RT_STRESS launches when set), spec as dec_t.sh
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/dec25600
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-dec25600
mode=$1; tag=$2; sh=$3; shift 3; args=""
for s in "$@"; do
  if [[ $s == --* ]]; then args="$args $s"; continue; fi
  IFS=: read l f gr bl ly <<< "$s"
  [[ $f == */* ]] && p=kernels/$f.s || p=kernels/dec/$f.s
  args="$args --v $l=${ly:-plain}:$p:$gr:0:relayout=2,block=$bl,p32=40/$gr"
done
ssh -o ControlPath=/tmp/r7-setup-%r@%h:%p rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu "docker exec -e RT_XROT=1 -e RT_STRESS=${RT_STRESS:-} $C bash /workspace/patches/in.sh $sh $mode results/$tag.json $args 2>&1 | grep -v Traceback"
