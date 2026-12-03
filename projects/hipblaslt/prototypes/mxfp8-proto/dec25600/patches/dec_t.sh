#!/bin/bash
# dec_t.sh TAG SHAPE spec... ; spec = label:file:grid:block[:layout plain|plc]  (kernels/dec/<file>.s) or raw --flyk etc
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/dec25600
tag=$1; sh=$2; shift 2; args=""
for s in "$@"; do
  if [[ $s == --* ]]; then args="$args $s"; continue; fi
  IFS=: read l f gr bl ly <<< "$s"
  [[ $f == */* ]] && p=kernels/$f.s || p=kernels/dec/$f.s
  args="$args --v $l=${ly:-plain}:$p:$gr:0:relayout=2,block=$bl,p32=40/$gr"
done
ssh -o ControlPath=/tmp/r7-setup-%r@%h:%p rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu "cd $R; RT_XROT=1 bash patches/timed.sh $tag $sh $args 2>&1 | grep -E '^\{|GATE|not idle|Error|error'"
