#!/bin/bash
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
$E kernels/q4.s $B CVP=3 LGP=1 QRB=4096
$E kernels/sbl.s $B CVP=3 LGP=1 QRB=4096 SBL=1
$E kernels/sbl0.s $B QRB=4096 SBL=1
for k in q4 sbl sbl0; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/q2.s $B CVP=3 LGP=1 QRB=2048
$E kernels/sbl2.s $B CVP=3 LGP=1 QRB=2048 SBL=1
$E kernels/sbl4.s $B CVP=4 LGP=1 QRB=2048 SBL=1
for k in q2 sbl2 sbl4; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
X="GRID=256 TAILH=2 WPOL= SNAKE=1 CVP=3 LGP=1 QRB=4096 SBL=1"
$E kernels/sbl_s1.s $X STNT=sc1
$E kernels/sbl_pp.s $X STNT=0
$E kernels/sbl_h1nt.s $X STNT=sc1 H1POL=1
$E kernels/aw.s $B CVP=3 LGP=1 QRB=4096 SBL=1 AW=1
python3 patches/hazscan.py scan kernels/aw.s | tail -1
$E kernels/rl.s $B CVP=3 LGP=1 QRB=4096 SBL=1 AW=1 RL=1
$E kernels/rl0.s $B CVP=3 LGP=1 QRB=4096 SBL=1 RL=1
for k in rl rl0; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
