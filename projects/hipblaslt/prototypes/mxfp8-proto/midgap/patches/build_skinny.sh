#!/bin/bash
# build_skinny.sh: decode-shape kernels (N=1, N=4) from round8/skinny gen3.py (hand-written assembly), light parameter
# changes per (M, K): rows per workgroup R (contiguous RC), K slices S (R*S <= 16), grid G = M / RC; then hazfix.py.
set -e; cd "$(dirname "$0")/.."; o=kernels/sk; mkdir -p $o
g() { local k=$1; shift; python3 patches/gen3.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s; }
for n in 1 4; do
  g m1152_n${n}       NT=$n K=5120 R=5 S=2 rows=c RC=4 nt=1 xpos=2 xcd=1      # skinny final (grid 256)
  g m1792_n${n}       NT=$n K=5120 R=7 S=2 rows=c RC=7 nt=1 xpos=2 xcd=1      # grid 256
  g m4096_n${n}       NT=$n K=1280 R=8 S=2 rows=c RC=8 nt=1 xpos=1 xcd=1      # skinny final (grid 512)
  g m5120_n${n}_r10   NT=$n K=2048 R=10 S=1 rows=c RC=10 nt=1 xpos=2 xcd=1    # grid 512
  g m5120_n${n}_r8    NT=$n K=2048 R=8 S=2 rows=c RC=8 nt=1 xpos=2 xcd=1      # grid 640
  g m8192_n${n}_r8    NT=$n K=1280 R=8 S=2 rows=c RC=8 nt=1 xpos=1 xcd=1      # grid 1024
  g m8192_n${n}_r16   NT=$n K=1280 R=16 S=1 rows=c RC=16 nt=1 xpos=1 xcd=1    # grid 512
  g m25600_n${n}_r4   NT=$n K=6144 R=4 S=4 rows=c RC=4 nt=1 xpos=2 xcd=1      # grid 6400 (S=2 needs > 256 VGPRs at K=6144)
  g m25600_n${n}_r5   NT=$n K=6144 R=5 S=3 rows=c RC=5 nt=1 xpos=2 xcd=1      # grid 5120
done
(cd $o && sha256sum *.s > SHA256SUMS)
