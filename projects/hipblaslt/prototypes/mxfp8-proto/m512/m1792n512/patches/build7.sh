#!/bin/bash
# build7.sh: emit512 sweep 7 (W(1) issue point: kernel entry vs after the fill's B(k))
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/e-$1.s "${@:2}"; }
B="S=10 D=3 ORDER=BWL EPI=1 ALPHA1=1 STNT=1"
e s10d3ean $B
e w1b0 $B W1AT=0
e w1b1 $B W1AT=1
e w1b3 $B W1AT=3
e w1b9 $B W1AT=9
