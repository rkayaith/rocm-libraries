#!/bin/bash
# build_x256.sh: persistent grid 256 with an uneven static split (XMAP uniform per group) where bigload's grid leaves CUs idle
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; N="CVP=3 LGP=1 QRB=4096 SBL=1 AW=1"
$E kernels/xm8u.s M=25600 N=8192 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N XMAP=400,400,400,400,400,400,400,400
$E kernels/p_x256_8192_2048_5120.s M=5120 N=8192 K=2048 TAILH=2 WPOL= STNT=1 $N GRID=256 XMAP=80,80,80,80,80,80,80,80
$E kernels/u_x256_16384_5120_1792.s M=1792 N=16384 K=5120 TAILH=2 WPOL= STNT=sc1 $N GRID=256 XMAP=56,56,56,56,56,56,56,56
$E kernels/u_x256_2048_6144_25600.s M=25600 N=2048 K=6144 TAILH=2 WPOL= STNT=sc1 $N GRID=256 XMAP=100,100,100,100,100,100,100,100
for k in xm8u p_x256_8192_2048_5120 u_x256_16384_5120_1792 u_x256_2048_6144_25600; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
