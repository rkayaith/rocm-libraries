#!/bin/bash
# mrun2.sh TAG SLOTS ROT "LABEL=KERNEL:GRID ..." (host side): gated paired timing at SHAPE (T_H1_H2, default 8192_1280_8192), RT_XROT=1, per-variant grids.
# Order: core = [prod, our variants..., FlyDSL configs..., tuned FlyDSL] rotated by ROT; prod wrapped as sacL,prod,sacR (SAC=KERNEL:GRID, a validated kernel).
# FLY: "label=kernelname ..." (default: flysweep.py neighbours of the shape minus FLYDROP labels).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/xcdbal
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-xcdbal
tag=$1; slots=$2; rot=$3; vs=$4; SH=${SHAPE:-8192_1280_8192}; IFS=_ read T H1 H2 <<< "$SH"
[[ -z $FLY ]] && FLY="$(docker exec -w /workspace $C python3 /prototypes/round7/coverage/patches/flysweep.py $T $H1 $H2 2>/dev/null | sed 's/--flyk //g')"
V="--v prod=plain:prod:0:0 --v sacL=p:${SAC%%:*}:${SAC#*:}:0 --v sacR=p:${SAC%%:*}:${SAC#*:}:0"; core="prod"
for x in $vs; do l=${x%%=*}; r=${x#*=}; V="$V --v $l=p:${r%%:*}:${r#*:}:0"; core="$core $l"; done
for x in $FLY; do [[ " $FLYDROP " == *" ${x%%=*} "* ]] && continue; V="$V --flyk $x"; core="$core ${x%%=*}"; done
core="$core flydsl"
arr=($core); n=${#arr[@]}; ord=""
for ((i=0;i<n;i++)); do l=${arr[$(( (i + rot) % n ))]}; [[ $l == prod ]] && ord="$ord,sacL,prod,sacR" || ord="$ord,$l"; done
ord=${ord#,}
echo "order $ord"
SHAPE=$SH bash $R/patches/gated.sh $tag "RT_ORDER=$ord RT_XROT=1 RT_SLOTS=$slots bash patches/run.sh time results/$tag.json --num ${NUM:-30} $V > results/logs/$tag.log 2>&1" | grep -E "idle|GATE"
cd $R && python3 patches/tsum.py $tag
