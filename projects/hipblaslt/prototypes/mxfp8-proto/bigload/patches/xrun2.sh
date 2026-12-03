#!/bin/bash
# xrun2.sh SHAPE GRID TAG SLOTS ROT (host side): paired timing of x_base/x_new at SHAPE=T_H1_H2 with flysweep.py neighbours + 8w_1x0 + the tuned call
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/bigload
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-bigload
sh=$1; g=$2; tag=$3; slots=$4; rot=$5; IFS=_ read T H1 H2 <<< "$sh"
F="$(docker exec -w /workspace $C python3 /prototypes/round7/coverage/patches/flysweep.py $T $H1 $H2 2>/dev/null | sed 's/--flyk //g') f1x0=8w_1x0"
cd $R && SHAPE=$sh GRID=$g SAC=kernels/x_base_$sh.s FLY="$F" bash patches/mrun.sh $tag $slots $rot "base=kernels/x_base_$sh.s new=kernels/x_new_$sh.s"
