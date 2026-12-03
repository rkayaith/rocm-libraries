#!/bin/bash
# build2.sh: emit512 sweep 2 (ring depth beyond 5, issue order permutations)
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/e-$1.s "${@:2}"; }
e s5bwl S=5 D=2 ORDER=BWL
e s5blw S=5 D=2 ORDER=BLW
e s5wbl S=5 D=2 ORDER=WBL
e s5lbw S=5 D=2 ORDER=LBW
e s5d3bwl S=5 D=3 ORDER=BWL
e s6bwl S=6 D=2 ORDER=BWL
e s7bwl S=7 D=2 ORDER=BWL
e s8bwl S=8 D=2 ORDER=BWL
e s6wlb S=6 D=2 ORDER=WLB
e s8wlb S=8 D=2 ORDER=WLB
e s6bwlw S=6 D=2 ORDER=BWL WSPLIT=2
