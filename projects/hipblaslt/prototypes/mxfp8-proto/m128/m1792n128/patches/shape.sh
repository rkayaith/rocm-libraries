#!/bin/bash
# shape.sh MODE SHAPE TAG [extra rt.py args] (host side): run rt.py for an epic shape with prod + specs/SHAPE.txt kernels
# + FlyDSL tuned (real call) + flysweep.py neighbours (+ specs/SHAPE.fly extra names).
# MODE check (dev GPU 7, RT_STRESS=300 on hipBLASLt-side variants), neg (dev GPU 7, wrong weight scales), time (GPU 6, gated).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m1792n128
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n128
mode=$1; sh=$2; tag=$3; shift 3
IFS=_ read T H1 H2 <<< "$sh"
V="--v prod=plain:prod:0:0 $(cat $R/specs/$sh.txt 2>/dev/null)"
F="$(docker exec -w /workspace $C python3 patches/flysweep.py $T $H1 $H2 2>/dev/null) $(cat $R/specs/$sh.fly 2>/dev/null)"
case $mode in
  check) docker exec -e RT_XROT=1 -e RT_STRESS=${RT_STRESS:-300} $C bash /workspace/patches/in.sh $sh check results/$tag.json $V $F "$@" ;;
  neg)   docker exec -e RT_XROT=1 $C bash /workspace/patches/in.sh $sh neg results/$tag.json $V $F "$@" ;;
  time)  RT_XROT=1 bash $R/patches/timed.sh $tag $sh $V $F "$@" ;;
esac
