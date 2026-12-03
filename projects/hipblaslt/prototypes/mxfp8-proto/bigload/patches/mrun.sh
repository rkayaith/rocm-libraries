#!/bin/bash
# mrun.sh TAG SLOTS ROT "LABEL=KERNEL ..." (host side): gated paired timing at SHAPE (default 8192_1280_8192), RT_XROT=1.
# Order: core = [prod, our variants..., FlyDSL configs...] rotated by ROT (0,1,2,...), prod wrapped as sacL,prod,sacR
# (sacrificial copies of SAC kernel, default kernels/c6.s); RT_ORDER enforces it in both pass directions.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/bigload
tag=$1; slots=$2; rot=$3; vs=$4; SAC=${SAC:-kernels/c6.s}; G=${GRID:-256}
V="--v prod=plain:prod:0:0 --v sacL=p:$SAC:$G:0 --v sacR=p:$SAC:$G:0"; core="prod"
for x in $vs; do l=${x%%=*}; k=${x#*=}; V="$V --v $l=p:$k:$G:0"; core="$core $l"; done
F=${FLY:-"f1x0=8w_1x0 f2x0=8w_2x0 f4x0=8w_4x0 pw2x4=flydsl_mxpsh_128x256x128_F8_F8_B16_w2_x4_sk1 pw0x4=flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1"}
for x in $F; do V="$V --flyk $x"; core="$core ${x%%=*}"; done
core="$core flydsl"
arr=($core); n=${#arr[@]}; ord=""
for ((i=0;i<n;i++)); do l=${arr[$(( (i + rot) % n ))]}; [[ $l == prod ]] && ord="$ord,sacL,prod,sacR" || ord="$ord,$l"; done
ord=${ord#,}
echo "order $ord"
bash $R/patches/gated.sh $tag "RT_ORDER=$ord RT_XROT=1 RT_SLOTS=$slots bash patches/run.sh time results/$tag.json $V > results/logs/$tag.log 2>&1" | grep -E "idle|GATE"
cd $R && python3 patches/tsum.py $tag
