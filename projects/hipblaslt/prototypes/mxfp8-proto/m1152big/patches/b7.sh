#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-140; }
m m1 emitm.py
m m1_s6 emitm.py S=6
m m1_d2 emitm.py D=2
m m1_d4 emitm.py D=4 NW=5
m dgtokp emitm.py DGNOMF DGNOW DGNOST
