#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-120; }
m dg8_wv2 emitq.py TT=128 N=8192 R=2 NS=4 DGWV2
m dg16_wv2 emitq.py R=1 NS=3 DGWV2
