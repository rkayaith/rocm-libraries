#!/bin/bash
# build_ts.sh: TS=1 (per-wave start/end stamp) diagnostics of the bigload finals: b3 (M=8192 N=8192 K=1280) and x_new for M=25600 N=8192/16384 K=6144
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"; N="CVP=3 LGP=1 QRB=4096 SBL=1 AW=1"
$E kernels/b3.s $B $N; $E kernels/ts_b3.s $B $N TS=1
$E kernels/x_new_16384_6144_25600.s M=25600 N=16384 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N
$E kernels/ts_16384_6144_25600.s M=25600 N=16384 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N TS=1
$E kernels/x_new_8192_6144_25600.s M=25600 N=8192 K=6144 GRID=3200 TAILH=2 WPOL= STNT=1 $N
$E kernels/ts_8192_6144_25600.s M=25600 N=8192 K=6144 GRID=3200 TAILH=2 WPOL= STNT=1 $N TS=1
(cd kernels && sha256sum -c SHA256SUMS 2>/dev/null | grep b3.s; sha256sum -c SHA256SUMS.x 2>/dev/null | grep 6144_25600)
