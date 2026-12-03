#!/bin/bash
# build_chain.sh: rebuild every big16k chain row (hand-written kernels) from the generated MT256x256 template (kernels/tmpl.s).
set -e; cd "$(dirname "$0")/.."
T=kernels/tmpl.s
E="python3 patches/emit16.py $T"; P="python3 patches/emitp.py $T"; Q="python3 patches/emitq.py $T"
$E kernels/c1.s                                       # hand-written base (FlyDSL _x4 tile map, 1280 WGs): weights to VGPRs 2 ahead, 4-stage token ring, 8-byte stores
$E kernels/c2.s EPI=lds                               # + whole-line output stores (LDS staging)
$E kernels/c3.s EPI=lds NW=4 FOLD=4                   # + K loop folded (4-tile body, 4 weight buffers)
$E kernels/c4.s EPI=lds NW=4 FOLD=4 STNT              # + non-temporal output stores
$E kernels/c5.s EPI=lds NW=4 FOLD=4 STNT TAILH=2      # + last 2 K tiles per token half, half-0 store overlapped
$P kernels/c6.s WPOL= GM=4                            # + persistent 256 WGs x 5 tiles, next tile prefetched across the tile boundary
$P kernels/c7.s WPOL= GM=8                            # + xcd-grouping: groups of 8 token tiles instead of FlyDSL's 4
$P kernels/c8.s WPOL= GM=8 HOVL=8                     # + half-1 store under the next tile's first 8 blocks
$Q kernels/c9.s WPOL= BS=12 HB1=700                   # + store spread: 3-stage ring + 16 KB staging per wave, half-1 stores spread over ~175 blocks
$Q kernels/c10.s WPOL= BS=12 HB1=700 LASTQ=1          # + last tile's tail per token quarter
python3 patches/hazchk.py kernels/c[0-9].s kernels/c10.s
for k in c1 c2 c3 c4 c5 c6 c7 c8 c9 c10; do sha256sum kernels/$k.s; done > kernels/SHA256SUMS
