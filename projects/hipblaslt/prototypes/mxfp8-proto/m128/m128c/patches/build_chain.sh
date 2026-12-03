#!/bin/bash
# build_chain.sh: round-8 m128c chain on top of the m128b final (wd), M=1152 N=128 K=5120, from the round-7 c128-x.s.
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/chain; mkdir -p $O
G='python3 spec128.py'
B='--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3'
X="$B --dred --dwide --fpoll --enc add1"
$G $K $O/wd.s   $B --pksum --ownreg --wide                              # m128b final
$G $K $O/xf.s   $X                                                      # + data-flag-split-exchange (4 splits)
$G $K $O/x5.s   $X --splits 5                                           # + 5 splits (grid 240)
$G $K $O/po.s   $X --splits 5 --obits=                                  # + plain output stores
$G $K $O/ed.s   $X --splits 5 --obits= --edoff                          # + epilogue addresses in the prologue
$G $K $O/pq.s   $X --splits 5 --obits= --edoff --pipe --psleep 3        # + pipelined polls (final)
F="$X --splits 5 --obits= --edoff --pipe --psleep 3"
$G $K $O/xf-trap.s $X --trap
$G $K $O/pq-trap.s $F --trap
$G $K $O/pq-neg.s  $F --neg
$G $K $O/pq-nr.s   $F --noreset
$G $K $O/pq-inj.s  $F --naninj
$G $K $O/pq-hw.s   $F --hwid
$G $K $O/pq-not-inj.s $X --splits 5 --obits= --edoff --pipe --psleep 3 --enc not --naninj --dpoll-max 20000
(cd $O && sha256sum *.s > SHA256SUMS)
sha256sum $K > $O/INPUT_SHA256
