#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m q5_e2 emitq.py R=1 NS=3 CPE=2
m q5_e3 emitq.py R=1 NS=3 CPE=3
m q8_e2 emitq.py TT=128 N=8192 R=2 NS=4 CPE=2
