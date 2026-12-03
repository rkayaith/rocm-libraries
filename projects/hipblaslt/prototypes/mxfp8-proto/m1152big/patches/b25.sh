#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-120; }
m re8b emitq.py TT=128 N=8192 R=2 NS=4
m re16b emitq.py R=1 NS=3
m t8_th emitq.py TT=128 N=8192 R=2 NS=4 TAILH=1
m t16_th emitq.py R=1 NS=3 TAILH=1
