#!/bin/bash
# chain.sh (cwd /workspace): m4096n128 chain rows, leave-one-out ablations, controls and diagnostics into k/ from the
# generated 2-wave kernel k/w2t64.s (MT32x64x256, MIWaveTile [1,4], MIWaveGroup [2,1]; cfg/ga2d256n4.yaml)
set -e
P="python3 patches/fast128.py k/w2t64.s"
FIN="pre=3 cs=1 sp=1 st=wide a1=1 vacc=1 lgp=1 nops=0 map=xcd fil=6"
$P k/c3_fp.s                                                         # fast path: round-7 chain steps (FlyDSL w1x2 tile, weights to registers)
$P k/c4_kpl.s pre=3                                                  # + kernarg-preload-loads
$P k/c5_cs.s pre=3 cs=1                                              # + AIHPBLAS-5999-compact-scales
$P k/c6_sp.s pre=3 cs=1 sp=1                                         # + scale-preload
$P k/c7_st.s pre=3 cs=1 sp=1 st=plain                                # + output-store-hint (plain)
$P k/c8_ep.s pre=3 cs=1 sp=1 st=plain a1=1 vacc=1 nops=0             # + epilogue-trim
$P k/c9_lg.s pre=3 cs=1 sp=1 st=plain a1=1 vacc=1 nops=0 lgp=1       # + mfma-lds-interleave
$P k/c10_xm.s pre=3 cs=1 sp=1 st=plain a1=1 vacc=1 nops=0 lgp=1 map=xcd   # + weight-sharing-xcd-map
$P k/c11_ws.s pre=3 cs=1 sp=1 st=wide a1=1 vacc=1 nops=0 lgp=1 map=xcd    # + wide-output-store
$P k/c12_fin.s $FIN                                                  # + lds-read-interleave (final)
# leave-one-out ablations of the final kernel
$P k/a_kpl.s $FIN pre=0
$P k/a_cs.s $FIN cs=0
$P k/a_sp.s $FIN sp=0
$P k/a_st.s $FIN st=wident
$P k/a_ep.s $FIN a1=0 vacc=0 nops=1
$P k/a_xm.s $FIN map=lin
$P k/a_ws.s $FIN st=plain
$P k/a_fil1.s $FIN fil=1
# tried at the final
$P k/t_w2x2.s $FIN wt=2
$P k/t_kw2.s $FIN kw=2 fil=1
$P k/t_lds.s pre=3 cs=1 sp=1 st=lds a1=1 vacc=1 lgp=1 nops=0 map=xcd fil=6
# controls
$P k/n_rot.s $FIN neg=N
$P k/n_poison.s $FIN neg=W
$P k/n_force.s $FIN force=1
# diagnostics (wrong output)
$P k/d_A.s $FIN dno=A
$P k/d_B.s $FIN dno=B
$P k/d_AB.s $FIN dno=AB
$P k/d_E.s $FIN empty=1
$P k/s_fin.s $FIN stamp=1
$P k/s_A.s $FIN stamp=1 dno=A
$P k/s_B.s $FIN stamp=1 dno=B
$P k/s_AB.s $FIN stamp=1 dno=AB
sha256sum k/w2t64.s k/c*.s k/a_*.s k/t_*.s k/n_*.s k/d_*.s k/s_*.s > kernels.sha256
