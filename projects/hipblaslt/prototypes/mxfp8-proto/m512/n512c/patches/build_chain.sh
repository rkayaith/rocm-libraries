#!/bin/bash
# build_chain.sh: n512c chain rows (from route512's r6-sps.s) and the final kernel's diagnostic/negative builds.
cd "$(dirname "$0")/.."
e() { python3 patches/emit512.py kernels/r6-sps.s kernels/$1.s "${@:2}"; }
e c1-lrp   S=3  D=2 ORDER=WLB                    # lds-read-prefetch: loop re-emitted, 1 barrier/K tile, ghost-free B loads
e c2-pla   S=10 D=3 ORDER=WLB                    # prefetch-lookahead: B ring 10 stages, weights 3 ahead
e c3-cio   S=10 D=3 ORDER=BWL                    # copy-issue-order: B copies first after the barrier
e c4-epo   S=10 D=3 ORDER=BWL EPI=1              # epilogue-overlap: store addresses under the last MFMAs, staging barrier dropped
e c5-nt    S=10 D=3 ORDER=BWL EPI=1 STNT=1       # output-store-hint: nt output stores (final)
python3 patches/tstamp.py kernels/c5-nt.s kernels/ts-c5.s ours
python3 patches/tstamp.py kernels/c4-epo.s kernels/ts-c4.s ours
sha256sum kernels/c*.s kernels/r6-sps.s > kernels/SHA256SUMS
