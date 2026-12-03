#!/bin/bash
# build_bigload.sh: bigload chain rows and leave-one-out kernels (M=8192 N=8192 K=1280) from emit8.py + kernels/tmpl.s
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; B="GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0"
$E kernels/c6.s $B                                   # bigstore final
$E kernels/b1.s $B CVP=3 LGP=1 QRB=4096              # + pipelined-output-conversion (batched conversion, precise lgkmcnt, 4 KB staging rounds)
$E kernels/b2.s $B CVP=3 LGP=1 QRB=4096 SBL=1        # + shared-token-scales
$E kernels/b3.s $B CVP=3 LGP=1 QRB=4096 SBL=1 AW=1   # + vgpr-half-accumulators = final
$E kernels/l_sbl.s $B CVP=3 LGP=1 QRB=4096 AW=1      # final without shared-token-scales
$E kernels/l_lgp.s $B CVP=3 QRB=4096 SBL=1 AW=1      # final without precise lgkmcnt
$E kernels/l_cvp.s $B CVP=1 LGP=1 QRB=4096 SBL=1     # final without batching (pipelined only) and AW
$E kernels/l_qrb.s $B CVP=3 LGP=1                    # pipelined conversion with 8 KB rounds (no SBL/AW)
$E kernels/l_q4.s $B QRB=4096                        # 4 KB staging rounds only
$E kernels/l_q4s.s $B QRB=4096 SBL=1                 # 4 KB rounds + shared-token-scales (no conversion change)
for k in c6 b1 b2 b3 l_sbl l_lgp l_cvp l_qrb l_q4 l_q4s; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
(cd kernels && sha256sum c6.s b1.s b2.s b3.s l_*.s > SHA256SUMS)
