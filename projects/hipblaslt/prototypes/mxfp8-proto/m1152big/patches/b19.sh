#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m q4 emitq.py R=2 NS=4
m q4_r1 emitq.py R=1 NS=3
m q4_b8 emitq.py R=2 NS=4 B2=8
m q4_r3b8 emitq.py R=3 NS=5 B2=8
m q8_b8 emitq.py TT=128 N=8192 R=2 NS=4 B2=8
