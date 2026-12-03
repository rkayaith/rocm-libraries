#!/bin/bash
# build_bsp.sh: c6 + token copies spread into the next K step (BSP of 8 after the barrier)
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
for b in 4 2 1; do $E kernels/bsp$b.s $B BSP=$b; done
$E kernels/bsp4w8.s $B BSP=4 BSPW=8
for k in bsp4 bsp2 bsp1 bsp4w8; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
