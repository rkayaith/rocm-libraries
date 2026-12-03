#!/bin/bash
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
$E kernels/cvp.s $B CVP=1
$E kernels/cvpl.s $B CVP=1 LGP=1
$E kernels/cvb3.s $B CVP=3 LGP=1
$E kernels/cvb5.s $B CVP=5 LGP=1
for k in cvp cvpl cvb3 cvb5; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
