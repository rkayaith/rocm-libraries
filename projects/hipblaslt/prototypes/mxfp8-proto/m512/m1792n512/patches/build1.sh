#!/bin/bash
# build1.sh: emit512 sweep 1 kernels from route512's r6-sps.s
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/e-$1.s "${@:2}"; }
e s2d2 S=2 D=2
e s3d2 S=3 D=2
e s4d2 S=4 D=2
e s5d2 S=5 D=2
e s3d3 S=3 D=3
e s5d3 S=5 D=3
e s5d2b S=5 D=2 ORDER=bfirst
e s5d2w S=5 D=2 WSPLIT=2
e s3d2w S=3 D=2 WSPLIT=2
