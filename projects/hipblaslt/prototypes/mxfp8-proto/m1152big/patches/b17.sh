#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m q3 emitq.py
m q3_c2 emitq.py CPS=2
m q8 emitq.py TT=128 N=8192
m q8_s2 emitq.py TT=128 N=8192 S=2
m q8_c2 emitq.py TT=128 N=8192 CPS=2
