#!/bin/bash
# build_bigstore.sh: rebuild the bigstore chain rows, ablations and other-shape kernels (hand-written assembly) from the
# generated MT256x256 template kernels/tmpl.s (header / argument metadata only; round8/big16k's) and record their hashes.
set -e
cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"
B="GRID=256 TAILH=2 WPOL="
$E kernels/c4.s $B STNT=sc1                       # round8/big8k final (sc1 stores)
$E kernels/c5.s $B STNT=sc1 SNAKE=1               # + k-order-snake
$E kernels/c6.s $B STNT=sc1 SNAKE=1 H1POL=0       # + burst-store-writeback = final
$E kernels/p_h1p.s $B STNT=sc1 H1POL=0            # ablation: burst-store-writeback without the snake
for spec in 16384_1280_8192:256 8192_1280_4096:256 16384_1280_4096:256 16384_5120_1792:224 8192_5120_1792:224 8192_2048_5120:160 \
            2048_1280_8192:256 2048_2048_5120:160 16384_6144_25600:256 2048_6144_25600:200 8192_6144_25600:3200; do
  sh=${spec%:*}; g=${spec#*:}; IFS=_ read T H1 H2 <<< "$sh"; w=; [[ $sh == 2048_1280_8192 || $sh == 2048_2048_5120 ]] && w=nt   # coverage finals: nt weights there
  X="M=$H2 N=$T K=$H1 GRID=$g TAILH=2 WPOL=$w"
  $E kernels/x_cov_$sh.s $X STNT=1                # coverage final (nt stores)
  $E kernels/x_pp_$sh.s $X STNT=0; $E kernels/x_s1_$sh.s $X STNT=sc1; $E kernels/x_s1p_$sh.s $X STNT=sc1 H1POL=0
  if [[ $g == 256 && $H1 == 1280 && $T != 2048 ]]; then
    $E kernels/x_snk_$sh.s $X STNT=sc1 SNAKE=1; $E kernels/x_snkp_$sh.s $X STNT=sc1 SNAKE=1 H1POL=0; $E kernels/x_snkpp_$sh.s $X STNT=0 SNAKE=1
  fi
done > /dev/null
for f in kernels/c?.s kernels/p_h1p.s kernels/x_*.s; do python3 patches/hazscan.py scan $f | grep -v "sites=0 " || true; done
(cd kernels && sha256sum c4.s c5.s c6.s p_h1p.s x_*.s > SHA256SUMS)
