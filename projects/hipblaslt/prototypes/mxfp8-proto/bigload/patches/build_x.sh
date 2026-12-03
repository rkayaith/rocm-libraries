#!/bin/bash
# build_x.sh: other large-N emit8 shapes: x_base_SH (bigstore's kept kernel per shape) and x_new_SH (+ CVP=3 LGP=1 QRB=4096 SBL=1 AW=1)
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"
N="CVP=3 LGP=1 QRB=4096 SBL=1 AW=1"
while read sh g opts; do
  IFS=_ read T H1 H2 <<< "$sh"; X="M=$H2 N=$T K=$H1 GRID=$g TAILH=2 $opts"
  $E kernels/x_base_$sh.s $X; $E kernels/x_new_$sh.s $X $N
  for k in base new; do python3 patches/hazscan.py scan kernels/x_${k}_$sh.s | tail -1; done
done <<'L'
16384_1280_8192 256 WPOL= STNT=0 SNAKE=1
16384_1280_4096 256 WPOL= STNT=0 SNAKE=1
8192_1280_4096 256 WPOL= STNT=sc1 SNAKE=1 H1POL=0
2048_6144_25600 200 WPOL= STNT=sc1
16384_5120_1792 224 WPOL= STNT=sc1
8192_5120_1792 224 WPOL= STNT=sc1
8192_2048_5120 160 WPOL= STNT=1
2048_1280_8192 256 WPOL=nt STNT=1
2048_2048_5120 160 WPOL=nt STNT=1
16384_6144_25600 256 WPOL= STNT=1
8192_6144_25600 3200 WPOL= STNT=1
L
(cd kernels && sha256sum x_*.s > SHA256SUMS.x)
