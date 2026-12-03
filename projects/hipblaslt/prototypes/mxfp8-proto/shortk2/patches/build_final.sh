#!/bin/bash
# build_final.sh (in the container): every chain row, final and leave-one-out kernel of patches/final.txt from the
# generators (hand-written assembly: gen3.py decode; hand-patched assembly: fast4k.py on round 7's generated d3.s),
# hazfix + hazscan fix, hazscan clean -> kernels/fin/ (same file names as kernels/d, kernels/n32) + SHA256SUMS;
# then compares with the timed kernels.
set -e; cd /workspace; o=kernels/fin; mkdir -p $o/d $o/n32
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
declare -A C=([1152]="K=5120 R=5 S=2 rows=c RC=4 nt=1 xcd=1" [1792]="K=5120 R=7 S=2 rows=c RC=7 nt=1 xcd=1"
  [4096]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1" [5120]="K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1" [8192]="K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1")
declare -A X0=([1152]=2 [1792]=2 [4096]=1 [5120]=2 [8192]=1)
g() { local m=$1 n=$2 tag=$3; shift 3; python3 patches/gen3.py $o/d/m${m}_n${n}_$tag.s NT=$n ${C[$m]} "$@" > /dev/null; hz $o/d/m${m}_n${n}_$tag.s; }
CS="csa=1"; RE="repi=1 rpre=1"
for m in 1152 1792 4096 5120 8192; do for n in 1 4; do x=xpos=${X0[$m]}
  g $m $n 0 $x                         # base (coverage sk/sk8 options, all hazscan rules)
  g $m $n 1 $x $CS                     # + AIHPBLAS-5999-compact-scales
  g $m $n 2 $x $CS repi=1              # register-epilogue as in shortk (store setup after the MFMAs; reference row)
  g $m $n 3 $x $CS $RE                 # + register-epilogue with the store setup before the MFMA loop
  g $m $n lcp $x $RE                   # leave-one-out: without compact scales
done; done
g 1152 4 3r xpos=2 $CS $RE xreg=1      # + activation-registers (N=4 K=5120)
g 1152 4 x4r xpos=4 $CS $RE xreg=1     # + load-order (4 weight steps before the activation and scale loads): final
g 1152 4 x4rlcp xpos=4 $RE xreg=1; g 1152 4 x4rlr xpos=4 $CS xreg=1
g 1792 4 3r xpos=2 $CS $RE xreg=1      # final M=1792 N=4
g 1792 4 3rlcp xpos=2 $RE xreg=1; g 1792 4 3rlr xpos=2 $CS xreg=1
g 1792 4 x4 xpos=4 $CS $RE             # load-order alternative without activation-registers
g 1792 1 x5 xpos=5 $CS $RE; g 1792 1 x5lcp xpos=5 $RE; g 1792 1 x5lr xpos=5 $CS
g 5120 1 x1 xpos=1 $CS $RE; g 5120 1 x1lcp xpos=1 $RE; g 5120 1 x1lr xpos=1 $CS
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
B="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 strict=1 aw=post"
O3="pre=3 ord=P+B0+B1+B2+A3+B3+A4+B4"
q() { local k=$1; shift; $Q $o/n32/$k.s "$@" > /dev/null; hz $o/n32/$k.s; }
for m in 4096 8192; do w=1; [[ $m == 8192 ]] && w=2
  q m${m}_0 m=$m waves=$w $B $O3                     # base = coverage q1 / q2 (s4096b emitter, all hazscan rules)
  q m${m}_lb3 m=$m waves=$w $B $O3 lb=3              # + activation-lookahead
  q m${m}_lb3x m=$m waves=$w $B $O3 lb=3 lrp=1       # + cross-tile-lds-prefetch
done
q m4096_p2d m=4096 waves=1 $B pre=2 ord=P+B0+B1+A2+A3+B2+A4 lb=3 lrp=1     # + load-order: final M=4096
q m4096_p2dnl m=4096 waves=1 $B pre=2 ord=P+B0+B1+A2+A3+B2+A4+B3+B4 lrp=1
q m4096_p2dnx m=4096 waves=1 $B pre=2 ord=P+B0+B1+A2+A3+B2+A4 lb=3
q m8192_p2c m=8192 waves=2 $B pre=2 ord=P+B0+A2+B1+A3+B2+A4 lb=3 lrp=1     # + load-order: final M=8192
q m8192_p2cnl m=8192 waves=2 $B pre=2 ord=P+B0+A2+B1+A3+B2+A4+B3+B4 lrp=1
q m8192_p2cnx m=8192 waves=2 $B pre=2 ord=P+B0+A2+B1+A3+B2+A4 lb=3
(cd $o && sha256sum d/*.s n32/*.s > SHA256SUMS)
bad=0; for f in $o/d/*.s; do cmp -s $f kernels/d/$(basename $f) || { echo "DIFF $f"; bad=1; }; done
for f in $o/n32/*.s; do cmp -s $f kernels/n32/$(basename $f) || { echo "DIFF $f"; bad=1; }; done
echo "build_final: $(ls $o/d/*.s $o/n32/*.s | wc -l) kernels, identical to the timed ones: $([[ $bad == 0 ]] && echo yes || echo NO)"
