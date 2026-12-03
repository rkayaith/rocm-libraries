#!/bin/bash
# build_pf.sh: c6 + next-weight-tile L2 prefetch variants
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
$E kernels/pf25.s $B PF=2 PFS=5

$E kernels/pf13.s $B PF=1 PFS=3
for k in pf25 pf13; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
