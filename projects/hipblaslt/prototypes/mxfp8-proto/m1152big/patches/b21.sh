#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m w1 emitw.py
m w1_r2 emitw.py R=2 NS=4
