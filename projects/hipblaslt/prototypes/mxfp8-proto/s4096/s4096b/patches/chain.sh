#!/bin/bash
# chain.sh (cwd /workspace): build the s4096b chain, ablations and controls into k/ from round 7's k/w2/d3.s
set -e
P="python3 patches/fast.py k/w2/d3.s"
W1="waves=1 pre=3 aw=post"
FIN="$W1 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 ord=P+B0+B1+B2+A3+B3+A4+B4"
OR="la=5 ord=P+B0+B1+B2+A3+B3+A4+B4"
$P k/c1_reemit.s pa=3                                   # round-7 fast path re-emitted at the kernarg-preload entry
$P k/c2_kpl.s pre=3                                     # + kernarg-preload-loads
$P k/c3_w1.s $W1                                        # + all-CU tile (256 one-wave WGs, FlyDSL t32x16 w1x1)
$P k/c4_cs.s $W1 cs=1                                   # + AIHPBLAS-5999-compact-scales
$P k/c5_sp.s $W1 cs=1 sp=1                              # + scale-preload (token scales)
$P k/c6_st.s $W1 cs=1 sp=1 st=plain                     # + cached-output-stores
$P k/c7_ep.s $W1 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1   # + epilogue-trim
$P k/c8_fin.s $FIN                                      # + prefetch-lookahead: weight tiles 3, 4 in the prologue (final)
# leave-one-out ablations of the final kernel
$P k/a_nt.s $W1 cs=1 sp=1 st=nt nops=0 a1=1 vacc=1 $OR
$P k/a_w2.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 $OR
$P k/a_pa.s waves=1 pre=0 pa=3 aw=post cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 $OR
$P k/a_cs.s $W1 sp=1 st=plain nops=0 a1=1 vacc=1 $OR
$P k/a_sp.s $W1 cs=1 st=plain nops=0 a1=1 vacc=1 $OR
$P k/a_ep.s $W1 cs=1 sp=1 st=plain $OR
# controls: rotated accumulators, poisoned store (must fail); strict trap build; 2-wave forced fallback
$P k/n_fin_N.s $FIN neg=N
$P k/n_fin_W.s $FIN neg=W
$P k/n_fin_g.s $FIN strict=1
$P k/n_w2_F.s pre=3 sp=1 st=plain nops=0 a1=1 vacc=1 $OR force=1  # expanded scales: the generic path can run
# diagnostics (wrong output): final without weight loads, without activation/scale loads, without both
$P k/d_A.s $FIN dno=A
$P k/d_B.s $FIN dno=B
$P k/d_AB.s $FIN dno=AB
sha256sum k/c?_*.s k/a_*.s k/n_*.s > k/SHA256SUMS
