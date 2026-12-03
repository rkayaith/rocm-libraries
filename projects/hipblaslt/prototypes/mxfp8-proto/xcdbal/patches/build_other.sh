#!/bin/bash
# build_other.sh: dynamic-tile-queues (DYNS) on the other large-N emit8 finals (bigload x_new kernels) + M=5120 N=16384 K=2048 (coverage big16k final)
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; N="CVP=3 LGP=1 QRB=4096 SBL=1 AW=1"
cp /prototypes/round7/coverage/kernels/rb/big/big16k_16384_2048_5120.s kernels/ 2>/dev/null || cp ../coverage/kernels/rb/big/big16k_16384_2048_5120.s kernels/
while read sh g opts; do
  IFS=_ read T H1 H2 <<< "$sh"; X="M=$H2 N=$T K=$H1 TAILH=2 $N"; tb=""; [[ $H1 == 1280 ]] && tb="TB1=2"
  [[ $sh != 16384_2048_5120 ]] && $E kernels/x_new_$sh.s $X GRID=$g $opts
  o=${opts/SNAKE=1/}; o=${o/H1POL=0/}
  [[ $opts == *SNAKE=1* ]] && $E kernels/o_ns_$sh.s $X GRID=$g $o
  [[ $sh == 16384_2048_5120 ]] && $E kernels/o_st_$sh.s $X GRID=256 $o
  $E kernels/o_dyn_$sh.s $X GRID=$g $o DYNS=1 $tb
  [[ $g != 256 ]] && $E kernels/o_d256_$sh.s $X GRID=256 $o DYNS=1 $tb
  for k in kernels/o_*_$sh.s; do python3 patches/hazscan.py scan $k | tail -1; done
done <<'L'
16384_1280_8192 256 WPOL= STNT=0 SNAKE=1
16384_1280_4096 256 WPOL= STNT=0 SNAKE=1
16384_5120_1792 224 WPOL= STNT=sc1
8192_2048_5120 160 WPOL= STNT=1
16384_2048_5120 256 WPOL= STNT=1
L
(cd kernels && sha256sum -c SHA256SUMS.x 2>/dev/null | grep -E "x_new_(16384_1280|16384_5120_1792|8192_2048)")
