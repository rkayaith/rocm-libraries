#!/bin/bash
# chain.sh (cwd /workspace): build the s5120 chain, leave-one-out ablations, controls and diagnostics into k/ from the
# generated 2-wave kernel k/w2n4.s (MT32x32x256, MIWaveTile [1,2], MIWaveGroup [2,1]; TensileLite w2.yaml, NTA4)
set -e
P="python3 patches/fast.py k/w2n4.s"
FIN="pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
$P k/c1_fp.s pa=3                                              # fast path: round-7 chain steps (weights after the kernarg wait)
$P k/c2_kpl.s pre=3                                            # + kernarg-preload-loads
$P k/c3_cs.s pre=3 cs=1                                        # + AIHPBLAS-5999-compact-scales
$P k/c4_sp.s pre=3 cs=1 sp=1                                   # + scale-preload (token scales)
$P k/c5_st.s pre=3 cs=1 sp=1 st=plain                          # + cached-output-stores
$P k/c6_ep.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1        # + epilogue-trim
$P k/c7_lg.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1  # + mfma-lds-interleave (partial lgkmcnt waits)
$P k/c8_fin.s $FIN                                             # + prefetch-lookahead: 2 weight tiles at entry, 4 ahead (final)
# tried, not kept: activation-lookahead (activation K tiles 4 ahead instead of all in the prologue), at c7 and at the final
$P k/t_lb7.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 lb=4
$P k/t_lb8.s $FIN lb=4
# leave-one-out ablations of the final kernel
$P k/a_kpl.s pre=0 pa=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1
$P k/a_cs.s pre=2 la=4 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1
$P k/a_sp.s pre=2 la=4 cs=1 st=plain nops=0 a1=1 vacc=1 lgp=1
$P k/a_nt.s pre=2 la=4 cs=1 sp=1 st=nt nops=0 a1=1 vacc=1 lgp=1
$P k/a_ep.s pre=2 la=4 cs=1 sp=1 st=plain lgp=1
$P k/a_lg.s pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1
$P k/a_pl.s pre=3 la=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1   # = c7 (prefetch-lookahead removed)
# controls: rotated accumulators, poisoned store (must fail)
$P k/n_fin_N.s $FIN neg=N
$P k/n_fin_W.s $FIN neg=W
# diagnostics (wrong output): final without weight loads, without activation/scale loads, without both; 256 WGs x 5 K tiles
$P k/d_A.s $FIN dno=A
$P k/d_B.s $FIN dno=B
$P k/d_AB.s $FIN dno=AB
$P k/d_k5.s $FIN units=5 grid=256
sha256sum k/c?_*.s k/a_*.s k/t_*.s k/n_*.s k/d_*.s > k/SHA256SUMS
