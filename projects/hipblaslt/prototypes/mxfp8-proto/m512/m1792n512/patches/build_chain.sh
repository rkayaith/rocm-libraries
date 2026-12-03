#!/bin/bash
# build_chain.sh (inside the container): m1792n512 chain rows and negative controls -> kernels/ (hand-written, gen64.py)
cd /workspace; mkdir -p kernels; rm -f kernels/*.s
g() { python3 patches/gen64.py base/l128-prod.s kernels/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
B="LRP=0 SC=tile STORE=direct TMAP=lin ORDER=WLB"
g c1-hw  S=2 D=1 LRP=0 SC=tile STORE=direct TMAP=lin ORDER=WLB   # preshuffle-to-registers + specialized-prologue (+ kernarg-preload-loads) + whole-row-activation-copies
g c2-pla S=6 D=2 LRP=0 SC=tile STORE=direct TMAP=lin ORDER=WLB   # prefetch-lookahead: FlyDSL nb6 / bd2
g c3-xcd S=6 D=2 LRP=0 SC=tile STORE=direct TMAP=x74 ORDER=WLB   # xcd-grouping: 7 weight tiles x 4 token tiles per XCD
g c4-lrp S=6 D=2 LRP=1 SC=tile STORE=direct TMAP=x74 ORDER=WLB   # lds-read-prefetch
g c5-sp  S=6 D=2 LRP=1 SC=pre  STORE=direct TMAP=x74 ORDER=WLB   # scale-preload
g c6-wl  S=6 D=2 LRP=1 SC=pre  STORE=stage  TMAP=x74 ORDER=WLB   # whole-line-output-store
g c7-ls  S=6 D=2 LRP=1 SC=pre  STORE=stage  TMAP=x74 INTER=LBW   # load-spread: LDS reads, copies, weight refill between the MFMAs
g c8-nt  S=6 D=2 LRP=1 SC=pre  STORE=stage  TMAP=x74 INTER=LBW NTD=1   # output-store-hint
g c9-et  S=6 D=2 LRP=1 SC=pre  STORE=stage  TMAP=x74 INTER=LBW NTD=1 EPO=1   # epilogue-trim
g c10-asr S=6 D=2 LRP=1 SC=pre STORE=stage  TMAP=x74 INTER=LBW NTD=1 EPO=1 SAI=1   # aligned-scale-reads (new)
# negative controls: weight scale bytes of the wrong K half
g n1-neg  S=2 D=1 LRP=0 SC=tile STORE=direct TMAP=lin ORDER=WLB NEG=1
g n5-neg  S=6 D=2 LRP=1 SC=pre  STORE=direct TMAP=x74 ORDER=WLB NEG=1
g n10-neg S=6 D=2 LRP=1 SC=pre STORE=stage  TMAP=x74 INTER=LBW NTD=1 EPO=1 SAI=1 NEG=1
sha256sum kernels/*.s base/l128-prod.s patches/gen64.py > kernels/SHA256SUMS
