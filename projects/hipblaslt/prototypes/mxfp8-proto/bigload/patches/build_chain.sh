#!/bin/bash
# build_chain.sh: rebuild every big8k chain row and ablation (hand-written kernels) from the generated MT256x256 template
# kernels/tmpl.s (header / kernel-argument metadata only; from round8/big16k, = cfg/sweep.yaml MT256x256 w4x1 kernel).
set -e; cd "$(dirname "$0")/.."
T=kernels/tmpl.s
E="python3 patches/emit8.py $T"
$E kernels/c1.s GRID=1024 TAILH=0 WPOL= STNT=0      # base: 1024 workgroups x one 256x256 tile, weights to VGPRs, whole-row token copies, 4-stage ring, whole-line stores
$E kernels/c2.s GRID=1024 TAILH=2 WPOL= STNT=0      # + tail-overlap
$E kernels/c3.s GRID=256 TAILH=2 WPOL= STNT=0       # + persistent-tile-loop (256 workgroups x 4 tiles, continuous K stream)
$E kernels/c4.s GRID=256 TAILH=2 WPOL= STNT=sc1     # + output-store-hint (sc1 stores) = final
# ablations on the final structure
$E kernels/a4_wnt.s WPOL=nt STNT=sc1                # non-temporal weight loads
$E kernels/a4_snt.s WPOL= STNT=1                    # nt output stores
$E kernels/a4_gm4.s WPOL= STNT=sc1 GM=4
$E kernels/a4_gm16.s WPOL= STNT=sc1 GM=16
$E kernels/a4_s3.s WPOL= STNT=sc1 S=3
$E kernels/a4_r4.s WPOL= STNT=sc1 R=4
$E kernels/a4_h2.s WPOL= STNT=sc1 HEADH=2           # previous tile's half-1 store under the next tile's first 2 K tiles
python3 patches/emit8h.py $T kernels/a4_dbuf.s STNT=sc1   # 256x128 sub-tiles, double-buffered accumulators, stores spread over the next sub-tile
for k in c1 c2 c3 c4 a4_wnt a4_snt a4_gm4 a4_gm16 a4_s3 a4_r4 a4_h2 a4_dbuf; do python3 ../coverage/patches/hazfix.py kernels/$k.s /tmp/hz_$k.s | grep -v "m0-ldsdma=0 valu-sgpr-vmem=0 valu-vgpr-readlane=0" || true; sha256sum kernels/$k.s; done > kernels/SHA256SUMS
cat kernels/SHA256SUMS
