#!/bin/bash
# build_chain.sh: rebuild every l512 chain row (hand-written kernels) from the generated MT256x256 template.
set -e; cd "$(dirname "$0")/.."
T=kernels/sweep-MT256x256x128_MI16x16x1_MIWT4_16_PGR2_PLR0_WG64_4_1.s
E="python3 patches/emit_l.py $T"
$E kernels/c1.s                                              # hand-written base: weights to VGPRs 2 ahead, 4-stage token ring, 8-byte stores
$E kernels/c2.s EPI=lds                                       # + whole-line output stores (LDS staging)
$E kernels/c3.s EPI=lds NW=4 FOLD=4                           # + K loop folded (4-tile body, 4 weight buffers)
$E kernels/c4.s EPI=lds NW=4 FOLD=4 STNT                      # + non-temporal output stores
$E kernels/c5.s EPI=lds NW=4 FOLD=4 STNT TAILH=2              # + last 2 K tiles per token half, half-0 store overlapped
$E kernels/c6.s EPI=lds NW=4 FOLD=4 STNT TAILH=2 WPOL=nt      # + non-temporal weight loads
for k in c1 c2 c3 c4 c5 c6; do sha256sum kernels/$k.s; done > kernels/SHA256SUMS
