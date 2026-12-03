#!/bin/bash
# build5.sh: emit512 sweep 5 (weight lookahead D 3-6 at ring depth 10, prologue weight placement)
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/e-$1.s "${@:2}"; }
e s10d3 S=10 D=3 ORDER=BWL
e s10d4 S=10 D=4 ORDER=BWL
e s10d5 S=10 D=5 ORDER=BWL
e s10d6 S=10 D=6 ORDER=BWL
e s10d3p S=10 D=3 ORDER=BWL WP=post
e s10d4p S=10 D=4 ORDER=BWL WP=post
e s10d5p S=10 D=5 ORDER=BWL WP=post
e s8d4 S=8 D=4 ORDER=BWL
e s11d4 S=11 D=4 ORDER=BWL
