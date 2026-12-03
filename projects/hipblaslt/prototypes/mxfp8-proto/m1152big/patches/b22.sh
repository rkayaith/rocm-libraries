#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-120; }
Q8="TT=128 N=8192 R=2 NS=4"; Q16="R=1 NS=3"
m re8 emitq.py $Q8; cmp kernels/re8.s kernels/c8_q.s && echo re8_identical
m re16 emitq.py $Q16; cmp kernels/re16.s kernels/c16_q.s && echo re16_identical
for d in NOWC NOTC HC NOW NOST; do l=$(echo $d | tr A-Z a-z); m dg8_$l emitq.py $Q8 DG$d; m dg16_$l emitq.py $Q16 DG$d; done
m l8_sto emitq.py $Q8 STO=direct
m l16_sto emitq.py $Q16 STO=direct
m s16_q8 emitq.py TT=128 N=16384 R=2 NS=4 GRID=512
