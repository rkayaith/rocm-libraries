#!/bin/bash
# build_diag1.sh: c6 (bigstore final) load diagnostics (wrong output) for ptime
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
$E kernels/c6.s $B
$E kernels/d6ld.s $B DGNOMFMA DGNOST
$E kernels/d6ldsc.s $B DGNOMFMA DGNOST DGNOSC
$E kernels/d6ldw.s $B DGNOMFMA DGNOST DGNOB
$E kernels/d6ldb.s $B DGNOMFMA DGNOST DGNOW
$E kernels/d6ldsame.s $B DGNOMFMA DGNOST DGSAME
$E kernels/d6none.s $B DGNOMFMA DGNOST DGNOLD
$E kernels/d6nost.s $B DGNOST
$E kernels/d6same.s $B DGSAME
