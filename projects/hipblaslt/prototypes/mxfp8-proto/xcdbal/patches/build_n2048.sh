#!/bin/bash
# build_n2048.sh: M=25600 N=2048 K=6144 (bigload x_new: grid 200, 4 tiles per workgroup) with dynamic tile queues
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; N="CVP=3 LGP=1 QRB=4096 SBL=1 AW=1"; A="M=25600 N=2048 K=6144 TAILH=2 WPOL= STNT=sc1 $N"
$E kernels/x_new_2048_6144_25600.s $A GRID=200
$E kernels/n2d200.s $A GRID=200 DYNS=1                     # same grid, dynamic queues
$E kernels/n2d256.s $A GRID=256 DYNS=1                     # all 256 CUs, 3.125 tiles per workgroup
$E kernels/n2h256.s $A GRID=256 DYNS=1 DYNH=16 DYNB=1      # + half-tile tail (one round of halves per queue)
$E kernels/n2h200.s $A GRID=200 DYNS=1 DYNH=12 DYNB=1
for k in n2d200 n2d256 n2h256 n2h200; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
(cd kernels && sha256sum -c SHA256SUMS.x 2>/dev/null | grep 2048_6144)
