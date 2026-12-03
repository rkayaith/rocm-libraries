#!/bin/bash
# q3.sh (host): attribution of the finals: diagnostics (paired, gated), timestamps, thread traces, counters.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/midgap; cd $R
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-midgap
echo "--v k3=pc:kernels/k3.s:224:0" > specs/k3.v; echo "--v i1=p:kernels/i1.s:160:0" > specs/i1.v
bash patches/pr.sh D2048 2048_5120_1792 fwd specs/k3.v specs/dgf.v
bash patches/pr.sh D128 128_2048_5120 fwd specs/i1.v specs/dgi.v
TMODE=tstamp RT_TS=16:128:14:128 RT_XROT=1 bash patches/timed.sh T2048 2048_5120_1792 --no-real --v ts_k3=pc:kernels/ts_k3.s:224:0 --v ts_b0pw=p:kernels/ts_b0pw.s:224:0 2>&1 | grep -E "TSTAMP|GATE"
TMODE=tstamp RT_TS=2:64:80:64 RT_XROT=1 bash patches/timed.sh T128 128_2048_5120 --no-real --v ts_i1=p:kernels/ts_i1.s:160:0 2>&1 | grep -E "TSTAMP|GATE"
dx() { docker exec -w /workspace $C "$@"; }
dx bash patches/att.sh k3 2048_5120_1792 3 --no-real --v k3=pc:kernels/k3.s:224:0
dx env ATT_RE=m1792n512 bash patches/att.sh i1 128_2048_5120 3 --no-real --v i1=p:kernels/i1.s:160:0
dx bash patches/pmc.sh k3 2048_5120_1792 --no-real --v k3=pc:kernels/k3.s:224:0
dx env PMC_RE=m1792n512 bash patches/pmc.sh i1 128_2048_5120 --no-real --v i1=p:kernels/i1.s:160:0
dx bash patches/pmc.sh fly128 128_2048_5120 --no-real --flyk fb=t64x64x256_w1x4_nb4_sk1_bd2
