#!/bin/bash
# q17.sh (host): three paired final runs at M=1152 N=16384 K=5120 (q16 vs token pair regions p16 / column-staggered p16s)
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
for o in fwd rev shuf; do bash patches/pr.sh LQ-$o 16384_5120_1152 $o specs/finQ16.txt; done
echo Q17DONE
