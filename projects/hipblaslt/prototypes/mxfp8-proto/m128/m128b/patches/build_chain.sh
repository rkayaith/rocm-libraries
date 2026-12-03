#!/bin/bash
# build_chain.sh: round-8 M=1152 N=128 K=5120 chain from the round-7 chain final c128-x.s (xcd-grouping row).
# Every row adds one step to the previous row (spec128.py options); hashes in ../kernels/m128b/chain/SHA256SUMS.
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128b/chain; mkdir -p $O
G='python3 spec128.py'
$G $K $O/sp.s                                                                        # specialized-prologue
$G $K $O/pss.s  --plain                                                              # + partial-store-scope
$G $K $O/kp.s   --plain --seq 'A0,A1|B0,S0,B1,S1'                                    # + kernarg-preload-loads
$G $K $O/ef.s   --plain --seq 'A0,A1|B0,S0,B1,S1,B2,S2,A2'                           # + entry-fill
$G $K $O/la.s   --plain --seq 'A0,A1|B0,S0,B1,S1,B2,S2,B3,S3,A2,A3' --ring 4 --ahead 3   # + prefetch-lookahead (3 ahead)
R='--plain --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --ring 4 --ahead 3 --spre'
$G $K $O/spre.s $R                                                                   # + scale-preload
$G $K $O/pk.s   $R --pksum                                                           # + parallel-reload (staged packed sum)
$G $K $O/rbi.s  $R --pksum --rfirst                                                  # + read-before-issue
$G $K $O/own.s  $R --pksum --rfirst --ownreg                                         # + own-partial-in-registers
$G $K $O/pm.s   $R --pksum --rfirst --ownreg --pairmap                               # + weight-sharing-xcd-map (grid 192)
$G $K $O/wd.s   $R --pksum --rfirst --ownreg --pairmap --wide                        # + wide-output-store (final)
$G $K $O/sp-trap.s --trap
$G $K $O/sp-neg.s --neg
$G $K $O/wd-trap.s $R --pksum --rfirst --ownreg --pairmap --wide --trap
$G $K $O/wd-neg.s  $R --pksum --rfirst --ownreg --pairmap --wide --neg
(cd $O && sha256sum *.s > SHA256SUMS)
sha256sum $K > $O/INPUT_SHA256
