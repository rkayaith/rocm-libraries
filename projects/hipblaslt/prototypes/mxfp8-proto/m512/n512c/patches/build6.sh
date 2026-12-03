#!/bin/bash
# build6.sh: emit512 sweep 6 (epilogue: addresses under the last MFMAs, alpha == 1 fast path, staging barrier, nt stores)
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/e-$1.s "${@:2}"; }
e s10d3 S=10 D=3 ORDER=BWL
e s10d3nt S=10 D=3 ORDER=BWL STNT=1
e s10d3e S=10 D=3 ORDER=BWL EPI=1 BAR1=1
e s10d3eb S=10 D=3 ORDER=BWL EPI=1
e s10d3ea S=10 D=3 ORDER=BWL EPI=1 ALPHA1=1
e s10d3ean S=10 D=3 ORDER=BWL EPI=1 ALPHA1=1 STNT=1
e s11d3ea S=11 D=3 ORDER=BWL EPI=1 ALPHA1=1
