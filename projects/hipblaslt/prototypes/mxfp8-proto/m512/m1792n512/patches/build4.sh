#!/bin/bash
# build4.sh: emit512 sweep 4 (fill depth F before the loop and catch-up C tiles per iteration; depth 11; D=3 at depth 10)
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/e-$1.s "${@:2}"; }
e s10f2c2 S=10 D=2 ORDER=BWL F=2 C=2
e s10f3c2 S=10 D=2 ORDER=BWL F=3 C=2
e s10f4c2 S=10 D=2 ORDER=BWL F=4 C=2
e s10f6c2 S=10 D=2 ORDER=BWL F=6 C=2
e s10f3c3 S=10 D=2 ORDER=BWL F=3 C=3
e s10f4c3 S=10 D=2 ORDER=BWL F=4 C=3
e s11bwl S=11 D=2 ORDER=BWL
e s11f4c2 S=11 D=2 ORDER=BWL F=4 C=2
e s10d3 S=10 D=3 ORDER=BWL
e s10d3f4c2 S=10 D=3 ORDER=BWL F=4 C=2
