#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m q3_r2 emitq.py R=2 NS=4
m q3_c3 emitq.py CPS=3
m q3_c17 emitq.py CPS=17
m q8_r2 emitq.py TT=128 N=8192 R=2 NS=4
m q8_r4 emitq.py TT=128 N=8192 R=4 NS=6
