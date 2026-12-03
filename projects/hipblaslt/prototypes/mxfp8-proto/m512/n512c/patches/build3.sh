#!/bin/bash
# build3.sh: emit512 sweep 3 (ring depth 8-10, MFMA placement, load-spread at depth 8)
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/e-$1.s "${@:2}"; }
e s8bwl S=8 D=2 ORDER=BWL
e s9bwl S=9 D=2 ORDER=BWL
e s10bwl S=10 D=2 ORDER=BWL
e s8d3bwl S=8 D=3 ORDER=BWL
e s8bmwl S=8 D=2 ORDER=BMWLN
e s8bwml S=8 D=2 ORDER=BWMLN
e s8mbwl S=8 D=2 ORDER=MBWLN
e s8bwlx S=8 D=2 ORDER=BWL WSPLIT=2
e s8bwmxl S=8 D=2 ORDER=BWMXLN WSPLIT=2
e s8lbw S=8 D=2 ORDER=LBW
