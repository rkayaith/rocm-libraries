#!/bin/bash
# q.sh MODE TAG SHAPE NAME[:GRID]... (host): quick run of kernels/NAME.s variants (+ prod), no FlyDSL. MODE check (dev GPU) | time | ptime (GPU 4, gated)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m1152big
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1152big
mode=$1; tag=$2; sh=$3; shift 3
V="--v prod=plain:prod:0:0"; for n in "$@"; do g=${n#*:}; [[ $g == $n ]] && g=256; n=${n%%:*}; V="$V --v $n=p:kernels/$n.s:$g:0${QX:+:$QX}"; done
case $mode in
  check) docker exec -e RT_XROT=1 -e RT_STRESS=${RT_STRESS:-0} $C bash /workspace/patches/in.sh $sh check results/$tag.json $V --no-real ;;
  *) RT_MODE=$mode RT_XROT=1 bash $R/patches/timed.sh $tag $sh $V --no-real ;;
esac
