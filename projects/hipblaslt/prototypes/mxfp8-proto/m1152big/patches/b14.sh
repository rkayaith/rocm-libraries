#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m q2 emitq.py
m q2_r2 emitq.py R=2 NS=4
m q2_r4 emitq.py R=4 NS=6
