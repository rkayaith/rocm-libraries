#!/bin/bash
# build_dynp.sh: DYNP (steal attempts pipelined over K steps) variants
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; N="CVP=3 LGP=1 QRB=4096 SBL=1 AW=1"
$E kernels/dp16.s M=25600 N=16384 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N DYNS=1 DYNP=1
$E kernels/dp8.s M=25600 N=8192 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N DYNS=1 DYNP=1
$E kernels/ts_dp16.s M=25600 N=16384 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N DYNS=1 DYNP=1 TS=1
$E kernels/ts_dp8.s M=25600 N=8192 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N DYNS=1 DYNP=1 TS=1
X="M=1792 N=16384 K=5120 TAILH=2 WPOL= STNT=sc1 $N DYNS=1 DYNP=1"; $E kernels/p_dyn_16384_5120_1792.s $X GRID=224; $E kernels/p_d256_16384_5120_1792.s $X GRID=256
X="M=5120 N=8192 K=2048 TAILH=2 WPOL= STNT=1 $N DYNS=1 DYNP=1 TB1=2"; $E kernels/p_dyn_8192_2048_5120.s $X GRID=160; $E kernels/p_d256_8192_2048_5120.s $X GRID=256
X="M=5120 N=16384 K=2048 TAILH=2 WPOL= STNT=1 $N DYNS=1 DYNP=1 TB1=2"; $E kernels/p_dyn_16384_2048_5120.s $X GRID=256
for k in dp16 dp8 p_dyn_16384_5120_1792 p_d256_16384_5120_1792 p_dyn_8192_2048_5120 p_d256_8192_2048_5120 p_dyn_16384_2048_5120; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/p_x256_8192_2048_5120.s M=5120 N=8192 K=2048 TAILH=2 WPOL= STNT=1 $N GRID=256 XMAP=80,80,80,80,80,80,80,80   # static persistent grid 256 (2.5 tiles per workgroup)
python3 patches/hazscan.py scan kernels/p_x256_8192_2048_5120.s | tail -1
