#!/bin/bash
# build_chain.sh (inside the container): l128 chain rows, negative controls and tried variants -> kernels/ (hand-written, gen.py)
cd /workspace; mkdir -p kernels; rm -f kernels/*.s
g() { python3 patches/gen.py base/prod.s kernels/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
g c1-hw   S=2 D=1 LRP=0 SC=tile STORE=direct BL=blk   # preshuffle-to-registers + specialized-prologue (+ kernarg-preload-loads): whole kernel hand-written
g c2-pla  S=5 D=2 LRP=0 SC=tile STORE=direct BL=blk   # prefetch-lookahead: FlyDSL nb5 / bd2
g c3-wl   S=5 D=2 LRP=0 SC=tile STORE=stage  BL=blk   # whole-line-output-store
g c4-arc  S=5 D=2 LRP=0 SC=tile STORE=stage  BL=row   # whole-row-activation-copies (new name; FlyDSL's A copy + XOR swizzle)
g c5-lrp  S=5 D=2 LRP=1 SC=tile STORE=stage  BL=row   # lds-read-prefetch
g c6-sp   S=5 D=2 LRP=1 SC=pre  STORE=stage  BL=row   # scale-preload (final)
g n6-neg  S=5 D=2 LRP=1 SC=pre  STORE=stage  BL=row NEG=1   # negative: weight scale bytes of the wrong K half
g n1-neg  S=2 D=1 LRP=0 SC=tile STORE=direct BL=blk NEG=1
sha256sum kernels/*.s base/prod.s > kernels/SHA256SUMS
