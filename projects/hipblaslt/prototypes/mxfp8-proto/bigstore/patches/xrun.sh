#!/bin/bash
# xrun.sh SHAPE TAG SLOTS ORDER (host side): gated paired timing of the large-N shape SHAPE=T_H1_H2 (capture from round7/coverage):
# prod, a sacrificial kernel, the kernels x_{cov,s1,s1p,snk,snkp}_SHAPE (ORDER fwd|rev), FlyDSL default call + flysweep.py
# neighbours (round7/coverage) + 8w_1x0, RT_XROT=1 with SLOTS rotating slots.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/bigstore
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-bigstore
sh=$1; tag=$2; slots=$3; order=$4; IFS=_ read T H1 H2 <<< "$sh"
ks=${KS:-"cov s1 s1p snk snkp"}; [[ $order == rev ]] && ks=$(echo $ks | tr " " "\n" | tac | tr "\n" " ")
V="--v prod=plain:prod:0:0 --v sac=p:kernels/x_${SAC:-sac}_$sh.s:${GRID:-256}:0"; for k in $ks; do V="$V --v $k=p:kernels/x_${k}_$sh.s:${GRID:-256}:0"; done
F="$(docker exec -w /workspace $C python3 /prototypes/round7/coverage/patches/flysweep.py $T $H1 $H2 2>/dev/null) --flyk f1x0=8w_1x0"
SHAPE=$sh bash $R/patches/vrun.sh $tag $slots $V $F
