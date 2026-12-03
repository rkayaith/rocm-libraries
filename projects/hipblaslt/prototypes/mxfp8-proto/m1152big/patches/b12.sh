#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m n3 emitn.py
m n3_t2 emitn.py TAILH=2
m n3_t1 emitn.py TAILH=1
m n3_s5 emitn.py S=5
m n3_16k emitn.py N=16384 GRID=512
m n3_16kp emitn.py N=16384 GRID=256
m n3_16kpt emitn.py N=16384 GRID=256 TAILH=2
