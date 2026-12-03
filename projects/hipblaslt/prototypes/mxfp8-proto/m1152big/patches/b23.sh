#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-120; }
m dg8_wv emitq.py TT=128 N=8192 R=2 NS=4 DGWV
m dg16_wv emitq.py R=1 NS=3 DGWV
m dg8_nowr emitq.py TT=128 N=8192 R=2 NS=4 DGNOWR
