#!/bin/bash
# q1.sh (host): baseline paired run, thread traces and counters of the coverage kernels and FlyDSL tuned, then FlyDSL sweeps.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/midgap; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-midgap
bash patches/pr.sh a1-2048 2048_5120_1792 rev specs/b0.v specs/fs2048.v
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/att.sh b0 2048_5120_1792 3 --no-real --v b0=p:kernels/b0.s:224:0
dx env ATT_RE='Cijk_|mxscale|flydsl|bmm' bash patches/att.sh fly2048 2048_5120_1792 3 --no-real --flyk ft=t128x128x128_w4x2_nb3_sk1
dx bash patches/att.sh c0 128_2048_5120 3 --no-real --v c0=p:kernels/c0.s:160:0
dx env ATT_RE='Cijk_|mxscale|flydsl|bmm' bash patches/att.sh fly128 128_2048_5120 3 --no-real --flyk ft=t64x64x128_w2x2_nb5_sk1_xcd
dx bash patches/pmc.sh b0 2048_5120_1792 --no-real --v b0=p:kernels/b0.s:224:0
dx bash patches/pmc.sh fly2048 2048_5120_1792 --no-real --flyk ft=t128x128x128_w4x2_nb3_sk1
dx bash patches/pmc.sh c0 128_2048_5120 --no-real --v c0=p:kernels/c0.s:160:0
dx bash patches/pmc.sh fly128 128_2048_5120 --no-real --flyk ft=t64x64x128_w2x2_nb5_sk1_xcd
for p in 0 1; do bash patches/pr.sh fw2048-$p 2048_5120_1792 fwd specs/b0.v specs/fw2048-$p.v; done
for p in 0 1 2; do bash patches/pr.sh fw128-$p 128_2048_5120 fwd specs/c0.v specs/fw128-$p.v; done
