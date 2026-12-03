#!/bin/bash
# build_chain.sh: every kernel of the dec25600 chain + leave-one-out (hand-written assembly), N=1 and N=4, then hazfix
# and hazscan (must report sites=0). Output kernels/chain/*.s + SHA256SUMS.
set -e; cd "$(dirname "$0")/.."; o=kernels/chain; mkdir -p $o
g() { local gen=$1 k=$2; shift 2; python3 patches/$gen.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; }
for n in 1 4; do
  g gen5 n${n}_2_ring    NT=$n R=5 S=3 G=256 W=4 D=16 XP=4                     # persistent-weight-ring (expanded scales)
  g gen5 n${n}_3_csa     NT=$n R=5 S=3 G=256 W=4 D=16 XP=4 csa=1               # + AIHPBLAS-5999-compact-scales
  g gen6 n${n}_4_align   NT=$n tord=c                                          # + aligned-slices (R=4 S=4, 5 waves/CU)
  g gen6 n${n}_5_window  NT=$n tord=s                                          # + row-window-order
  g gen7 n${n}_6_split   NT=$n                                                 # + simd-balanced-split
  g gen7 n${n}_7_regepi  NT=$n edpp=1                                          # + register-epilogue (final)
  g gen7 n${n}_loo_csa   NT=$n edpp=1 csa=0                                    # final without compact scales
  g gen7 n${n}_loo_nt    NT=$n edpp=1 nt=0                                     # final without nt weight loads
  g gen7 n${n}_loo_xcd   NT=$n edpp=1 xcd=0                                    # final without XCD grouping
  g gen7 n${n}_loo_win   NT=$n edpp=1 tord=c                                   # final with contiguous per-workgroup tiles
done
(cd $o && sha256sum *.s > SHA256SUMS); ls $o | wc -l
