#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-140; }
m n2 emitm.py TOK=lds N=16384 GRID=512
