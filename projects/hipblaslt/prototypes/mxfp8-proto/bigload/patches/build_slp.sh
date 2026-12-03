#!/bin/bash
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
$E kernels/slp1.s $B SLP=1
$E kernels/slp2.s $B SLP=2
$E kernels/slp4.s $B SLP=4
