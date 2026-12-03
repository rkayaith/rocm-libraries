#!/bin/bash
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
$E kernels/d6x3.s $B DGXSKIP=3
$E kernels/d6x6.s $B DGXSKIP=6
