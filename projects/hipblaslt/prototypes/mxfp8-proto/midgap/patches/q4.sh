#!/bin/bash
# q4.sh (host): attribution of the N=2048 final r2g (diagnostics, timestamps, trace, counters) and sustained power/energy of both shapes.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/midgap; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-midgap
echo "--v r2g=pc:kernels/r2g.s:224:0" > specs/r2g.v
bash patches/pr.sh D2048g 2048_5120_1792 fwd specs/r2g.v specs/dgg.v
TMODE=tstamp RT_TS=16:128:14:128 RT_XROT=1 bash patches/timed.sh T2048g 2048_5120_1792 --no-real --v ts_r2g=pc:kernels/ts_r2g.s:224:0 --v ts_k3=pc:kernels/ts_k3.s:224:0 2>&1 | grep -E "TSTAMP|GATE"
TMODE=ptime RT_XROT=1 bash patches/timed.sh P2048 2048_5120_1792 --v prod=plain:prod:0:0 --v b0=p:kernels/b0.s:224:0 --v r2g=pc:kernels/r2g.s:224:0 2>&1 | grep -E "PTIME|GATE"
TMODE=ptime RT_XROT=1 bash patches/timed.sh P128 128_2048_5120 --v prod=plain:prod:0:0 --v c0=p:kernels/c0.s:160:0 --v i1=p:kernels/i1.s:160:0 --flyk fb1=t64x64x256_w1x4_nb4_sk1_bd2 2>&1 | grep -E "PTIME|GATE"
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/att.sh r2g 2048_5120_1792 3 --no-real --v r2g=pc:kernels/r2g.s:224:0
dx bash patches/pmc.sh r2g 2048_5120_1792 --no-real --v r2g=pc:kernels/r2g.s:224:0
dx env PMC_RE=m1792n512 bash patches/pmc.sh i1 128_2048_5120 --no-real --v i1=p:kernels/i1.s:160:0
